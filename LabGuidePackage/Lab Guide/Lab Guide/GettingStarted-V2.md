# Getting Started: Deploy a Static Website on Azure Blob Storage

### Estimated Duration: 45 minutes hands-on / 60-minute lab slot

## Scenario

In this lab, you will publish a simple static website by using Azure Blob Storage static website hosting. You will complete the entire lab in the Azure portal: create a Storage account in the provided resource group and location, enable static website hosting, upload `index.html` and `404.html` to the generated `$web` container, and verify the public website endpoint in a browser.

## Lab Overview

Azure Storage can host static website content directly from a Blob Storage container named `$web`. After static website hosting is enabled, Azure provides a primary web endpoint where browser users can access your uploaded HTML files.

This lab is intentionally **Azure portal only**. You will not use Azure Cloud Shell, Azure CLI, Azure PowerShell, scripts, or command-line tools for any learner steps. All Azure resource creation, configuration, file upload, verification, validation, and cleanup activities are performed through the Azure portal and a web browser.

## Sign in to the Azure Portal

1. Open a browser and go to <https://portal.azure.com>.
2. Sign in with the lab-provided account:
   - **Username:** `<inject key="AzureAdUserEmail"></inject>`
   - **Password:** `<inject key="AzureAdUserPassword"></inject>`
3. If prompted to stay signed in, select the option appropriate for your lab environment.
4. If prompted to choose a directory or subscription, use the lab-provided Azure environment.

> [!Important]
> This lab uses a temporary Azure environment. Create resources only in the resource group and region listed in this guide.

## Lab Environment Details

Use the following lab-provided values throughout the exercises:

| Item | Value |
| --- | --- |
| Azure subscription | `<inject key="SubscriptionID"></inject>` |
| Microsoft Entra tenant | `<inject key="TenantID"></inject>` |
| Deployment ID | `<inject key="DeploymentID"></inject>` |
| Resource group | `<inject key="GET-ResourceGroupName"></inject>` |
| Location / Region | `<inject key="GET-Location"></inject>` |

You will create one learner-managed Azure Storage account in the provided resource group. Storage account names must be globally unique across Azure, so your name may need to include a short personal or lab-specific suffix.

## Objectives

By the end of this lab, you will be able to:

- Create a Standard general-purpose v2 Azure Storage account by using the Azure portal.
- Enable the **Static website** feature for Blob Storage.
- Upload `index.html` and `404.html` files to the generated `$web` container by using the portal upload experience.
- Locate and open the Storage account primary web endpoint.
- Confirm the static website and custom error page are publicly reachable in a browser.
- Clean up the learner-created Storage account from the Azure portal.

## Prerequisites

Before you begin, ensure you have:

- Access to the Azure portal with the provided lab credentials.
- Permission to create and delete Storage accounts in the provided resource group.
- A browser for portal access and website testing.
- A local text editor, such as Notepad, Visual Studio Code, or another plain-text editor, to create the two HTML files used by the lab.

No Cloud Shell, Azure CLI, Azure PowerShell, local terminal, or command prompt is required.

## Portal-Only Expectations

This lab must be completed using the Azure portal and browser-based experiences only:

- Use <https://portal.azure.com> for all Azure configuration tasks.
- Use the Azure portal **Create**, **Static website**, **Containers**, and **Upload** blades for resource management.
- Use a normal browser tab to test the static website endpoint.
- Do **not** open Azure Cloud Shell.
- Do **not** run Azure CLI commands.
- Do **not** run Azure PowerShell cmdlets.
- Do **not** deploy or use virtual machines.

> [!Note]
> Validation buttons in the lab platform may run automated checks in the background. Those checks are not learner steps and do not require you to use any command-line tools.

## Architecture

The lab uses a minimal Azure architecture: one Storage account in one provided resource group. The Storage account hosts static content from the `$web` blob container and exposes the site through the Azure Storage static website primary endpoint.

```mermaid
flowchart LR
    Learner[Lab learner browser]
    Portal[Azure portal]
    RG[Provided resource group<br/><inject key="GET-ResourceGroupName"></inject>]
    SA[Azure Storage account<br/>Standard StorageV2]
    Blob[Blob service]
    Static[Static website hosting]
    Web[$web container]
    Index[index.html]
    Error[404.html]
    Endpoint[Primary web endpoint]

    Learner --> Portal
    Portal --> RG
    RG --> SA
    SA --> Blob
    Blob --> Static
    Static --> Web
    Web --> Index
    Web --> Error
    Static --> Endpoint
    Learner --> Endpoint
```

## Components

| Component | Purpose |
| --- | --- |
| Provided resource group | The only resource group you should use for this lab. |
| Provided location | The Azure region to use when creating the Storage account. |
| Azure Storage account | The learner-created resource that stores and serves the website files. |
| Blob service static website feature | Enables browser access to static files through a web endpoint. |
| `$web` container | The special container created by Azure when static website hosting is enabled. |
| `index.html` | The default page shown when visitors open the website endpoint. |
| `404.html` | The custom error page shown for missing paths. |
| Primary endpoint | The public URL used to test the live static website. |

## Exercise Summary

You will complete the lab in three exercises:

1. **Create the Storage account** — Create a Standard LRS, general-purpose v2 Storage account in the provided resource group and location.
2. **Enable static website hosting and upload files** — Enable static website hosting, configure `index.html` and `404.html`, and upload both files to `$web`.
3. **Verify the live site and clean up** — Open the primary endpoint, test the custom error page, run final validation before cleanup, and delete the Storage account.

## Cleanup Warning

At the end of the lab, delete only the Storage account that you created for this exercise. Deleting the Storage account also deletes the `$web` container and all uploaded website files.

> [!Important]
> Do not delete the lab resource group unless your instructor or lab provider explicitly tells you to do so. Other lab platform resources or validation dependencies may exist in the same resource group.

## Next Step

Continue to **Exercise 01: Create the Storage Account**.