# Exercise 02: Enable Static Website Hosting and Upload Files

### Estimated Duration: 20 Minutes

## Scenario

Your Storage account has been created and is ready to host a small static website. In this exercise, you will use only the Azure portal to enable the Blob Storage static website feature, define the default and error pages, create two local HTML files from provided snippets, and upload them into the generated `$web` container.

## Overview

You will sign in to the Azure portal, open the Storage account you created in the provided resource group, enable static website hosting, set `index.html` and `404.html`, and upload both files using the portal upload experience. The `index.html` file must include the phrase **Azure Blob Storage Static Website** so the lab validation can confirm the uploaded content later.

## Objectives

- Task 1: Sign in and open your Storage account
- Task 2: Enable static website hosting
- Task 3: Create the sample HTML files locally
- Task 4: Upload the files to the `$web` container
- Task 5: Run Validation 2

## Task 1: Sign in and open your Storage account

In this task, you will sign in to the Azure portal and locate the Storage account you created in Exercise 1.

1. Open a browser and go to <https://portal.azure.com>.

2. Sign in with the following lab credentials:

   - **Username:** `<inject key="AzureAdUserEmail"></inject>`
   - **Password:** `<inject key="AzureAdUserPassword"></inject>`

3. If prompted to stay signed in, choose the option that is appropriate for your lab environment.

4. In the Azure portal search bar, search for and select **Resource groups**.

5. Open the lab resource group named `<inject key="GET-ResourceGroupName"></inject>`.

6. Locate and select the Storage account you created in Exercise 1.

7. Confirm that the Storage account is in the correct subscription and resource group:

   - **Subscription ID:** `<inject key="SubscriptionID"></inject>`
   - **Tenant ID:** `<inject key="TenantID"></inject>`
   - **Deployment ID:** `<inject key="DeploymentID"></inject>`

> [!Important]
> Complete this exercise in the Azure portal only. Do not use Azure CLI, Azure PowerShell, or Cloud Shell.

## Task 2: Enable static website hosting

In this task, you will turn on static website hosting for the Blob service and configure the default document names.

1. In your Storage account menu, scroll to the **Data management** section.

2. Select **Static website**.

3. Set **Static website** to **Enabled**.

4. In **Index document name**, enter:

   ```text
   index.html
   ```

5. In **Error document path**, enter:

   ```text
   404.html
   ```

6. Select **Save**.

7. Wait for the portal to finish saving the configuration.

8. Confirm that the **Primary endpoint** field appears on the Static website page.

> [!Note]
> Enabling static website hosting automatically creates a special container named `$web`. You will upload your website files to that container in a later task.

## Task 3: Create the sample HTML files locally

In this task, you will create `index.html` and `404.html` on your local computer by copying the provided snippets into a local text editor.

1. Open a local text editor on your computer, such as Notepad, TextEdit in plain-text mode, or another plain-text editor available in your lab environment.

2. Create a new file and paste the following content into it:

   ```html
   <!DOCTYPE html>
   <html lang="en">
   <head>
       <meta charset="UTF-8">
       <meta name="viewport" content="width=device-width, initial-scale=1.0">
       <title>Azure Blob Storage Static Website</title>
       <style>
           body {
               font-family: Arial, sans-serif;
               margin: 0;
               min-height: 100vh;
               display: flex;
               align-items: center;
               justify-content: center;
               background: linear-gradient(135deg, #0078d4, #50e6ff);
               color: #ffffff;
           }
           main {
               max-width: 760px;
               padding: 40px;
               border-radius: 16px;
               background: rgba(0, 0, 0, 0.25);
               box-shadow: 0 12px 30px rgba(0, 0, 0, 0.25);
               text-align: center;
           }
           h1 {
               margin-top: 0;
               font-size: 2.5rem;
           }
           p {
               font-size: 1.2rem;
               line-height: 1.6;
           }
       </style>
   </head>
   <body>
       <main>
           <h1>Azure Blob Storage Static Website</h1>
           <p>Your static website is hosted from Azure Blob Storage.</p>
           <p>This page was uploaded to the <strong>$web</strong> container through the Azure portal.</p>
       </main>
   </body>
   </html>
   ```

3. Save the file locally with the exact name:

   ```text
   index.html
   ```

4. Create another new file in the same text editor and paste the following content into it:

   ```html
   <!DOCTYPE html>
   <html lang="en">
   <head>
       <meta charset="UTF-8">
       <meta name="viewport" content="width=device-width, initial-scale=1.0">
       <title>Page not found</title>
       <style>
           body {
               font-family: Arial, sans-serif;
               margin: 0;
               min-height: 100vh;
               display: flex;
               align-items: center;
               justify-content: center;
               background: #f3f2f1;
               color: #323130;
           }
           main {
               max-width: 680px;
               padding: 40px;
               border-radius: 12px;
               background: #ffffff;
               box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
               text-align: center;
           }
           a {
               color: #0078d4;
               font-weight: 600;
           }
       </style>
   </head>
   <body>
       <main>
           <h1>404 - Page not found</h1>
           <p>The page you requested does not exist.</p>
           <p><a href="/">Return to the home page</a></p>
       </main>
   </body>
   </html>
   ```

5. Save the second file locally with the exact name:

   ```text
   404.html
   ```

6. Confirm that both files are saved with the `.html` extension and are not saved as `.txt` files.

> [!Important]
> The `index.html` file must contain the exact phrase **Azure Blob Storage Static Website**. A later validation checks for this text on the live website.

## Task 4: Upload the files to the `$web` container

In this task, you will upload your two local HTML files to the static website container using the Azure portal.

1. Return to your Storage account in the Azure portal.

2. In the Storage account menu, under **Data storage**, select **Containers**.

3. Select the container named **$web**.

   > [!Tip]
   > If you do not see the `$web` container, return to **Data management > Static website**, confirm that static website hosting is set to **Enabled**, and select **Save** again.

4. On the `$web` container page, select **Upload**.

5. In the **Upload blob** pane, browse to and select your local `index.html` file.

6. Leave the default upload settings unchanged, then select **Upload**.

7. Wait until the upload finishes and confirm that `index.html` appears in the container file list.

8. Select **Upload** again.

9. Browse to and select your local `404.html` file.

10. Leave the default upload settings unchanged, then select **Upload**.

11. Wait until the upload finishes and confirm that both files appear in the `$web` container:

    - `index.html`
    - `404.html`

> [!Note]
> Blob names are case-sensitive. Make sure the uploaded file names are exactly `index.html` and `404.html`.

## Task 5: Run Validation 2

In this task, you will run the inline validation to confirm that static website hosting is enabled and that the required files are present in the `$web` container.

1. Confirm the following configuration before running validation:

   - Static website hosting is **Enabled**.
   - **Index document name** is `index.html`.
   - **Error document path** is `404.html`.
   - The `$web` container contains `index.html` and `404.html`.

2. Run the validation for this exercise.

<validation step="Static website hosting is enabled"/>

3. If the validation fails, review the error message, correct the Storage account static website settings or file uploads in the Azure portal, and run the validation again.

## Summary

You enabled Azure Blob Storage static website hosting, configured `index.html` and `404.html` as the index and error documents, created both HTML files locally, and uploaded them to the `$web` container through the Azure portal. Your Storage account is now configured to serve a simple static website, which you will verify in the next exercise.
