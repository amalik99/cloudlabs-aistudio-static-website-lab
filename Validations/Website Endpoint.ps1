using namespace System.Net

# Note: $sub (subscription id) and $DID (deployment id) are injected by the platform.
$rg = "rg-staticwebsite-$DID"
$count = 0
$found = $false
$lastFailure = "Website endpoint was not validated."

function Send-ValidationResponse {
    param(
        [Parameter(Mandatory = $true)][string]$Status,
        [Parameter(Mandatory = $true)][string]$Message
    )

    $message = @{
        Status  = $Status
        Message = $Message
    } | ConvertTo-Json

    Push-OutputBinding -Name Response -Value ([HttpResponseContext]@{
        StatusCode = [HttpStatusCode]::OK
        Body       = $message
    })
}

do {
    $count = $count + 1
    try {
        Set-AzContext -Subscription $sub -ErrorAction Stop | Out-Null

        $resourceGroup = Get-AzResourceGroup -Name $rg -ErrorAction SilentlyContinue
        if (-not $resourceGroup) {
            $matchingResourceGroups = Get-AzResourceGroup -ErrorAction Stop | Where-Object {
                $_.ResourceGroupName -like "*$DID*" -and $_.ResourceGroupName -notlike "NetworkWatcherRG*"
            }

            if ($matchingResourceGroups.Count -eq 1) {
                $rg = $matchingResourceGroups[0].ResourceGroupName
                $resourceGroup = $matchingResourceGroups[0]
            }
        }

        if (-not $resourceGroup) {
            $lastFailure = "Resource group '$rg' was not found for deployment '$DID'. Create the Storage account in the lab-provided resource group, then try again."
            Send-ValidationResponse -Status "Failed" -Message $lastFailure
            Start-Sleep -Seconds 10
            continue
        }

        $storageAccounts = Get-AzStorageAccount -ResourceGroupName $rg -ErrorAction Stop
        if (-not $storageAccounts) {
            $lastFailure = "No Storage accounts were found in resource group '$rg'. Create the Storage account and enable static website hosting, then try again."
            Send-ValidationResponse -Status "Failed" -Message $lastFailure
            Start-Sleep -Seconds 10
            continue
        }

        $checkedEndpoints = @()
        foreach ($storageAccount in $storageAccounts) {
            $endpoint = $null
            if ($storageAccount.PrimaryEndpoints -and $storageAccount.PrimaryEndpoints.Web) {
                $endpoint = [string]$storageAccount.PrimaryEndpoints.Web
            }

            if ([string]::IsNullOrWhiteSpace($endpoint)) {
                $checkedEndpoints += "$($storageAccount.StorageAccountName): no primary web endpoint"
                continue
            }

            $checkedEndpoints += "$($storageAccount.StorageAccountName): $endpoint"

            try {
                $response = Invoke-WebRequest -Uri $endpoint -Method Get -UseBasicParsing -TimeoutSec 30 -ErrorAction Stop
                $statusCode = [int]$response.StatusCode
                $content = [string]$response.Content

                if ($statusCode -ge 200 -and $statusCode -lt 300 -and $content -like "*Azure Blob Storage Static Website*") {
                    $found = $true
                    $lastFailure = $null
                    Send-ValidationResponse -Status "Succeeded" -Message "The static website endpoint '$endpoint' for Storage account '$($storageAccount.StorageAccountName)' returned HTTP $statusCode and contains 'Azure Blob Storage Static Website'."
                    break
                }
                elseif ($statusCode -ge 200 -and $statusCode -lt 300) {
                    $lastFailure = "The endpoint '$endpoint' for Storage account '$($storageAccount.StorageAccountName)' returned HTTP $statusCode, but the page content does not contain 'Azure Blob Storage Static Website'. Upload the provided index.html to the `$web container, then try again."
                }
                else {
                    $lastFailure = "The endpoint '$endpoint' for Storage account '$($storageAccount.StorageAccountName)' returned HTTP $statusCode, not a 2xx success response."
                }
            }
            catch {
                $lastFailure = "The endpoint '$endpoint' for Storage account '$($storageAccount.StorageAccountName)' could not be reached. Error: $($_.Exception.Message)"
            }
        }

        if (-not $found) {
            if ([string]::IsNullOrWhiteSpace($lastFailure)) {
                $endpointList = if ($checkedEndpoints.Count -gt 0) { $checkedEndpoints -join "; " } else { "no static website endpoints found" }
                $lastFailure = "No reachable static website endpoint containing 'Azure Blob Storage Static Website' was found in resource group '$rg'. Checked: $endpointList."
            }

            Send-ValidationResponse -Status "Failed" -Message $lastFailure
            Start-Sleep -Seconds 10
        }
    }
    catch {
        $lastFailure = "Error during website endpoint check. Attempt $count of 3. Error: $($_.Exception.Message)"
        Send-ValidationResponse -Status "Failed" -Message $lastFailure
        Start-Sleep -Seconds 10
    }
} while ($count -lt 3 -and -not $found)

# Post-loop: if every attempt failed, emit a final failure JSON so CloudLabs always sees a structured result.
if (-not $found) {
    if ([string]::IsNullOrWhiteSpace($lastFailure)) {
        $lastFailure = "Website endpoint not found in RG '$rg' after 3 attempts."
    }

    Send-ValidationResponse -Status "Failed" -Message "Website endpoint validation failed in RG '$rg' after 3 attempts. Last result: $lastFailure"
}
