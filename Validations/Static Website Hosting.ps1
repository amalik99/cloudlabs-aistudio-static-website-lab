using namespace System.Net

# Note: $sub (subscription id) and $DID (deployment id) are injected by the platform.
$rg = "rg-staticweb-$DID"
$count = 0
$found = $false
$lastFailure = "Static website hosting validation has not run."

function Send-ValidationResponse {
    param(
        [string]$Status,
        [string]$Message
    )

    $responseBody = @{
        Status  = $Status
        Message = $Message
    } | ConvertTo-Json

    Push-OutputBinding -Name Response -Value ([HttpResponseContext]@{
        StatusCode = [HttpStatusCode]::OK
        Body       = $responseBody
    })
}

do {
    $count = $count + 1
    try {
        Set-AzContext -Subscription $sub -ErrorAction Stop

        $targetResourceGroup = Get-AzResourceGroup -Name $rg -ErrorAction SilentlyContinue

        if (-not $targetResourceGroup) {
            $candidateResourceGroups = Get-AzResourceGroup -ErrorAction Stop | Where-Object { $_.ResourceGroupName -like "*$DID*" }
            foreach ($candidateResourceGroup in $candidateResourceGroups) {
                $candidateStorageAccounts = Get-AzStorageAccount -ResourceGroupName $candidateResourceGroup.ResourceGroupName -ErrorAction SilentlyContinue
                if ($candidateStorageAccounts) {
                    $targetResourceGroup = $candidateResourceGroup
                    $rg = $candidateResourceGroup.ResourceGroupName
                    break
                }
            }
        }

        if (-not $targetResourceGroup) {
            $lastFailure = "Lab resource group '$rg' was not found and no resource group containing deployment id '$DID' has a Storage account."
        }
        else {
            $storageAccounts = Get-AzStorageAccount -ResourceGroupName $rg -ErrorAction Stop

            if (-not $storageAccounts) {
                $lastFailure = "No Storage account was found in lab resource group '$rg'. Create a Storage account in the provided lab resource group before enabling static website hosting."
            }
            else {
                foreach ($storageAccount in $storageAccounts) {
                    $accountName = $storageAccount.StorageAccountName
                    $blobService = Get-AzStorageBlobServiceProperty -ResourceGroupName $rg -StorageAccountName $accountName -ErrorAction Stop
                    $staticWebsite = $blobService.StaticWebsite

                    if (-not $staticWebsite) {
                        $lastFailure = "Storage account '$accountName' in RG '$rg' does not expose static website properties. Open the Static website blade and save the required settings."
                        continue
                    }

                    $isEnabled = $staticWebsite.Enabled -eq $true
                    $hasIndexDocument = $staticWebsite.IndexDocument -ceq "index.html"
                    $hasErrorDocument = $staticWebsite.ErrorDocument404Path -ceq "404.html"

                    if (-not $isEnabled) {
                        $lastFailure = "Static website hosting is not enabled for Storage account '$accountName' in RG '$rg'."
                        continue
                    }

                    if (-not $hasIndexDocument -or -not $hasErrorDocument) {
                        $lastFailure = "Static website hosting is enabled for Storage account '$accountName', but index document is '$($staticWebsite.IndexDocument)' and error document is '$($staticWebsite.ErrorDocument404Path)'. Expected index.html and 404.html."
                        continue
                    }

                    $webContainerName = '$web'
                    $context = New-AzStorageContext -StorageAccountName $accountName -UseConnectedAccount -ErrorAction Stop
                    $webContainer = Get-AzStorageContainer -Name $webContainerName -Context $context -ErrorAction SilentlyContinue
                    if (-not $webContainer) {
                        $lastFailure = "Static website settings are correct for Storage account '$accountName', but the '$webContainerName' container was not found. Save the Static website settings and upload the site files."
                        continue
                    }

                    $indexBlob = Get-AzStorageBlob -Container $webContainerName -Blob "index.html" -Context $context -ErrorAction SilentlyContinue
                    $errorBlob = Get-AzStorageBlob -Container $webContainerName -Blob "404.html" -Context $context -ErrorAction SilentlyContinue

                    if (-not $indexBlob -or -not $errorBlob) {
                        $missingFiles = @()
                        if (-not $indexBlob) { $missingFiles += "index.html" }
                        if (-not $errorBlob) { $missingFiles += "404.html" }
                        $lastFailure = "Static website settings are correct for Storage account '$accountName', but the '$webContainerName' container is missing blob(s): $($missingFiles -join ', '). Upload both index.html and 404.html."
                        continue
                    }

                    $found = $true
                    $messageText = "Static website hosting is enabled for Storage account '$accountName' in RG '$rg' with index document 'index.html', error document '404.html', and both '$webContainerName/index.html' and '$webContainerName/404.html' uploaded."
                    break
                }
            }
        }

        if ($found) {
            Send-ValidationResponse -Status "Succeeded" -Message $messageText
        }
        else {
            Send-ValidationResponse -Status "Failed" -Message "$lastFailure Attempt $count of 3."
            if ($count -lt 3) {
                Start-Sleep -Seconds 10
            }
        }
    }
    catch {
        $lastFailure = "Error during static website hosting check. Attempt $count of 3. Error: $($_.Exception.Message)"
        $message = @{
            Status  = "Failed"
            Message = $lastFailure
        } | ConvertTo-Json
        Push-OutputBinding -Name Response -Value ([HttpResponseContext]@{
            StatusCode = [HttpStatusCode]::OK
            Body       = $message
        })
        Start-Sleep -Seconds 10
    }
} while ($count -lt 3 -and -not $found)

# Post-loop: if every attempt failed, emit a final failure JSON so CloudLabs
# always sees a structured result.
if (-not $found) {
    $message = @{
        Status  = "Failed"
        Message = "Static website hosting validation failed for lab resource group '$rg' after 3 attempts. $lastFailure"
    } | ConvertTo-Json
    Push-OutputBinding -Name Response -Value ([HttpResponseContext]@{
        StatusCode = [HttpStatusCode]::OK
        Body       = $message
    })
}
