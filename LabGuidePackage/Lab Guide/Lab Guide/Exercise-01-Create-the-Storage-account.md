# Exercise 01: Create the Storage account

### Estimated Duration: 15 Minutes

## Scenario

Your team needs a low-cost Azure Storage account to host a static website with Azure Blob Storage. In this exercise, you will use the Azure portal only to create a Standard general-purpose v2 Storage account with locally redundant storage in the lab-provided resource group and region.

## Overview

You will sign in to the Azure portal, open the provided lab resource group, create a new Storage account, select the required Standard LRS and StorageV2 settings, and confirm the deployment completed successfully. At the end of the exercise, you will run the first inline validation to verify that a Storage account exists in the correct lab resource group.

## Objectives

- Task 1: Sign in to the Azure portal and locate the lab resource group
- Task 2: Create a Standard LRS StorageV2 account
- Task 3: Confirm the deployment and run Validation 1

## Task 1: Sign in to the Azure portal and locate the lab resource group

In this task, you will sign in with your assigned lab credentials and open the resource group where all lab resources must be created.

1. Open a browser and go to <https://portal.azure.com>.

2. Sign in using the following lab credentials:

   - **Username:** `<inject key="AzureAdUserEmail"></inject>`
   - **Password:** `<inject key="AzureAdUserPassword"></inject>`

3. If prompted to stay signed in, choose the option that is appropriate for your lab environment.

4. In the Azure portal search box at the top of the page, search for and select **Resource groups**.

5. Open the lab-provided resource group:

   - **Resource group:** `<inject key="GET-ResourceGroupName"></inject>`

6. Confirm that the resource group is associated with your lab subscription:

   - **Subscription ID:** `<inject key="SubscriptionID"></inject>`
   - **Tenant ID:** `<inject key="TenantID"></inject>`

7. Keep this resource group page open. You will create the Storage account from here.

> [!Important]
> Create resources only in the provided resource group, `<inject key="GET-ResourceGroupName"></inject>`, and only in the lab-provided region, `<inject key="GET-Location"></inject>`. This helps ensure that the automated validations can find your work.

## Task 2: Create a Standard LRS StorageV2 account

In this task, you will create the Storage account that will later host the static website files.

1. On the resource group page for `<inject key="GET-ResourceGroupName"></inject>`, select **Create**.

2. In the Marketplace search box, enter **Storage account**.

3. Select **Storage account** from the results, and then select **Create**.

4. On the **Basics** tab, configure the following settings:

   | Setting | Value |
   |---|---|
   | **Subscription** | Select the subscription for this lab. |
   | **Resource group** | `<inject key="GET-ResourceGroupName"></inject>` |
   | **Storage account name** | Enter a globally unique name, such as `stweb<inject key="DeploymentID"></inject>` if it is available. If the portal reports that the name is unavailable, add a few lowercase letters or numbers. |
   | **Region** | `<inject key="GET-Location"></inject>` |
   | **Performance** | **Standard** |
   | **Redundancy** | **Locally-redundant storage (LRS)** |

   > [!Note]
   > Storage account names must be globally unique across Azure. Use only lowercase letters and numbers, and use 3 to 24 characters total.

5. If the **Advanced** tab includes an **Account kind** option, confirm that it is set to **StorageV2** or **General-purpose v2**.

6. Leave the remaining settings at their default values unless your instructor or lab environment specifies otherwise.

7. Select **Review** or **Review + create**.

8. Wait for Azure to validate the configuration.

9. Confirm that the validation summary shows the intended settings:

   - Resource group: `<inject key="GET-ResourceGroupName"></inject>`
   - Region: `<inject key="GET-Location"></inject>`
   - Performance: **Standard**
   - Redundancy: **Locally-redundant storage (LRS)**
   - Account kind: **StorageV2** or **General-purpose v2**

10. Select **Create**.

11. Wait for the deployment to finish. This usually takes a few minutes.

> [!Tip]
> If the deployment fails because the Storage account name is already in use, return to the **Basics** tab and choose a different globally unique name.

## Task 3: Confirm the deployment and run Validation 1

In this task, you will open the newly created Storage account and run the inline validation for this exercise.

1. When the deployment completes, select **Go to resource**.

2. On the Storage account **Overview** page, confirm the following details:

   | Detail | Expected value |
   |---|---|
   | **Resource group** | `<inject key="GET-ResourceGroupName"></inject>` |
   | **Location** | `<inject key="GET-Location"></inject>` |
   | **Performance** | **Standard** |
   | **Replication** | **Locally-redundant storage (LRS)** |
   | **Account kind** | **StorageV2** or **General-purpose v2** |

3. If you are not on the Storage account page, return to **Resource groups**, open `<inject key="GET-ResourceGroupName"></inject>`, and then select your Storage account from the resource list.

4. If you need to identify your lab instance during support or troubleshooting, use this deployment ID:

   - **Deployment ID:** `<inject key="DeploymentID"></inject>`

5. Run the inline validation below to confirm that a Storage account exists in the lab resource group.

<validation step="Storage account exists"/>

> [!Important]
> Do not delete the Storage account after this validation. You will use it in the next exercise to enable static website hosting and upload the website files.

## Summary

In this exercise, you signed in to the Azure portal, opened the lab resource group, created a Standard LRS general-purpose v2 Storage account in the lab-provided region, and ran Validation 1 to confirm that the resource exists. In the next exercise, you will enable static website hosting and upload the website content to the `$web` container.
