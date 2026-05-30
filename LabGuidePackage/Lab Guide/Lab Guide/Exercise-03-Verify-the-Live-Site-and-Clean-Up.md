# Exercise 03: Verify the Live Site and Clean Up

### Estimated Duration: 15 Minutes

## Scenario

Your static website files are now uploaded to Azure Blob Storage. In this exercise, you will use the Azure portal and a browser to confirm that the website is reachable from its primary web endpoint, verify that the custom error page appears for a missing page, run the final validation, and then delete only the Storage account that you created for this lab.

## Overview

You will copy the **Primary endpoint** from the Storage account **Static website** page, open the endpoint in a browser, test both the home page and a missing path, run the CloudLabs validation before cleanup, and then remove the learner-created Storage account through the Azure portal.

## Objectives

- Task 1: Sign in to the Azure portal and locate the Storage account
- Task 2: Copy and test the primary web endpoint
- Task 3: Run the final validation before cleanup
- Task 4: Delete only the learner-created Storage account

## Task 1: Sign in to the Azure portal and locate the Storage account

In this task, you will sign in to the Azure portal and open the Storage account that contains your static website.

1. Open a browser and go to <https://portal.azure.com>.

2. Sign in using the lab-provided credentials:

   - **Username:** `<inject key="AzureAdUserEmail"></inject>`
   - **Password:** `<inject key="AzureAdUserPassword"></inject>`

3. If prompted to stay signed in, select the option that is appropriate for your lab environment.

4. In the Azure portal search bar, search for and select **Resource groups**.

5. Open the lab resource group named `<inject key="GET-ResourceGroupName"></inject>`.

6. In the resource group, select the Storage account that you created earlier in this lab.

   > [!Tip]
   > If you are unsure which resource is yours, look for a resource with **Type** set to **Storage account** in the lab resource group. Do not select or delete any resource that you did not create during this lab.

## Task 2: Copy and test the primary web endpoint

In this task, you will copy the static website primary endpoint, verify that `index.html` loads, and confirm that a missing path displays the custom `404.html` page.

1. In your Storage account left menu, under **Data management**, select **Static website**.

2. On the **Static website** page, locate the **Primary endpoint** value.

3. Copy the full **Primary endpoint** URL.

   > [!Note]
   > The endpoint usually looks similar to `https://<storage-account-name>.zXX.web.core.windows.net/`. Your exact URL will be different.

4. Open a new browser tab and paste the **Primary endpoint** URL into the address bar.

5. Confirm that the website home page loads successfully.

6. Confirm that the page displays the phrase:

   `Azure Blob Storage Static Website`

   ![](./media/exercise-03-index-page.png)

7. In the browser address bar, append a missing path to the endpoint URL, such as:

   `/missing-page.html`

   For example, if your endpoint is `https://example.z22.web.core.windows.net/`, browse to `https://example.z22.web.core.windows.net/missing-page.html`.

8. Confirm that your custom `404.html` page appears.

   ![](./media/exercise-03-404-page.png)

9. Keep the **Primary endpoint** URL available. You may need it while reviewing your results. Your lab deployment ID is `<inject key="DeploymentID"></inject>`.

   > [!Important]
   > Complete the validation in the next task before deleting the Storage account. The validation cannot succeed after the Storage account has been deleted.

## Task 3: Run the final validation before cleanup

In this task, you will run the final CloudLabs validation to confirm that the primary web endpoint is reachable and that the expected website content is present.

1. Return to the lab guide validation area for this exercise.

2. Select the validation button for **Website endpoint is reachable**.

3. Wait for the validation to complete.

4. Confirm that the validation result shows **Succeeded** before continuing to cleanup.

<validation step="Website endpoint is reachable"/>

> [!Important]
> Do not proceed to cleanup until this validation has succeeded. If it fails, return to the Storage account **Static website** page, verify that the primary endpoint opens in a browser, and confirm that `index.html` contains the phrase `Azure Blob Storage Static Website`.

## Task 4: Delete only the learner-created Storage account

In this task, you will clean up by deleting only the Storage account that you created for this lab.

1. In the Azure portal, go back to the lab resource group named `<inject key="GET-ResourceGroupName"></inject>`.

2. Select the Storage account that you created during this lab.

3. On the Storage account **Overview** page, select **Delete**.

4. Read the deletion confirmation carefully.

5. When prompted, enter the Storage account name exactly as shown in the portal.

6. Confirm the deletion.

7. Wait until the portal notification indicates that the Storage account deletion has completed.

8. Return to the resource group and confirm that your Storage account no longer appears in the resource list.

   ![](./media/exercise-03-delete-storage-account.png)

> [!Important]
> Delete only the Storage account that you created in this lab. Do not delete the resource group, subscription-level resources, or any resources that were provided by the lab platform.

## Summary

You verified that the Azure Blob Storage static website endpoint loads `index.html`, confirmed that a missing path displays the custom `404.html` page, completed the final website endpoint validation, and cleaned up by deleting only the learner-created Storage account through the Azure portal.