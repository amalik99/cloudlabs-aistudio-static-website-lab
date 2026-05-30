using namespace System.Net

# Note: $sub (subscription id) and $DID (deployment id) are injected by the platform.
$rg = "rg-staticweb-$DID"
$count = 0
$found = $false
$lastFailureDetail = "No Storage account has been found yet."

# The primary expected lab resource group name is based on the static website lab scenario.
# If the deployment uses a different prefix, also look for a resource group that contains the deployment id.
$resourceGroupCandidates = @($rg)

do {
    $count = $count + 1
    try {
        Set-AzContext -Subscription $sub -ErrorAction Stop

        $matchingResourceGroups = Get-AzResourceGroup -ErrorAction Stop | Where-Object { $_.ResourceGroupName -like "*$DID*" }
        foreach ($candidateRg in $matchingResourceGroups) {
            if ($resourceGroupCandidates -notcontains $candidateRg.ResourceGroupName) {
                $resourceGroupCandidates += $candidateRg.ResourceGroupName
            }
        }

        $storageAccounts = @()
        $searchedResourceGroups = @()

        foreach ($candidateRgName in $resourceGroupCandidates) {
            $candidateRgObject = Get-AzResourceGroup -Name $candidateRgName -ErrorAction SilentlyContinue
            if ($null -ne $candidateRgObject) {
                $searchedResourceGroups += $candidateRgName
                $accountsInRg = @(Get-AzStorageAccount -ResourceGroupName $candidateRgName -ErrorAction SilentlyContinue)
                if ($accountsInRg.Count -gt 0) {
                    $rg = $candidateRgName
                    $storageAccounts = $accountsInRg
                    break
                }
            }
        }

        if ($storageAccounts.Count -gt 0) {
            $preferredAccount = $storageAccounts | Where-Object { $_.Kind -eq "StorageV2" -and $_.Sku.Name -eq "Standard_LRS" } | Select-Object -First 1
            if ($null -ne $preferredAccount) {
                $found = $true
                $messageText = "Storage account '$($preferredAccount.StorageAccountName)' exists in resource group '$rg' with recommended settings: Kind '$($preferredAccount.Kind)' and SKU '$($preferredAccount.Sku.Name)'."
            }
            else {
                $account = $storageAccounts | Select-Object -First 1
                $found = $true
                $messageText = "Storage account '$($account.StorageAccountName)' exists in resource group '$rg'. Current settings are Kind '$($account.Kind)' and SKU '$($account.Sku.Name)'. Recommended settings for this lab are StorageV2 and Standard_LRS."
            }
        }
        else {
            if ($searchedResourceGroups.Count -gt 0) {
                $lastFailureDetail = "No Storage account was found in the searched lab resource group(s): $($searchedResourceGroups -join ', '). Create a Storage account in the provided lab resource group, preferably Standard performance, LRS redundancy, and StorageV2/general-purpose v2."
            }
            else {
                $lastFailureDetail = "The expected lab resource group '$rg' was not found, and no resource group containing deployment id '$DID' was found. Open the provided lab resource group and create a Storage account there, preferably Standard_LRS and StorageV2."
            }
        }

        if ($found) {
            $message = @{
                Status  = "Succeeded"
                Message = $messageText
            } | ConvertTo-Json
        } else {
            $message = @{
                Status  = "Failed"
                Message = $lastFailureDetail
            } | ConvertTo-Json
        }
        Push-OutputBinding -Name Response -Value ([HttpResponseContext]@{
            StatusCode = [HttpStatusCode]::OK
            Body       = $message
        })
    }
    catch {
        $message = @{
            Status  = "Failed"
            Message = "Error while checking for a Storage account. Attempt $count of 3. Error: $($_.Exception.Message)"
        } | ConvertTo-Json
        Push-OutputBinding -Name Response -Value ([HttpResponseContext]@{
            StatusCode = [HttpStatusCode]::OK
            Body       = $message
        })
        Start-Sleep -Seconds 10
    }
} while ($count -lt 3 -and -not $found)

# Post-loop: if every attempt failed, emit a final failure JSON so CloudLabs always sees a structured result.
if (-not $found) {
    $message = @{
        Status  = "Failed"
        Message = "Storage account not found in the lab resource group after 3 attempts. $lastFailureDetail"
    } | ConvertTo-Json
    Push-OutputBinding -Name Response -Value ([HttpResponseContext]@{
        StatusCode = [HttpStatusCode]::OK
        Body       = $message
    })
}
