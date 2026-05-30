# Deploy a Static Website on Azure Blob Storage

## Cloud platform
- Platform: Azure
- Cloud Account Type: Dedicated Azure Subscription
- Pre-Deployed Resource Groups: Single Resource Group
- Regions: Use the lab-provided Azure region output by the deployment, expected as `GET-Location` / ARM output `location`.
- Usage Policy URL: none

## Cloud Identity Provisions
- Create Service Principal (Azure): on — required so CloudLabs can deploy the ARM template, apply Azure RBAC/policy guardrails, run validation scripts, and clean up lab resources.

## Monitoring
- Dynamic RGs Available: off — this lab uses one fixed/pre-created resource group for all learner work.
- Allow Custom Resource Group Name: off — learners must use the single lab resource group supplied by the platform.

## Cloud Template
- ARM/CFT path: DeploymentPackage/deploy-01.json
- Parameter path: DeploymentPackage/deploy-01.parameters.json
- Excluding Output Parameters: none
- Approx Deployment Duration: 5 minutes

## Template Permissions
### Attendee custom role
- Permission Type: azure_custom_role
- Profile Type: Attendee
- Scope Level: Resource Group scope — the single lab resource group only.
- Permission / file reference: DeploymentPackage/rbac-storage-static-website-contributor.json. Grants least-privilege access to create, read, update, and delete Storage accounts; manage Blob static website settings; and upload/read/delete blobs in the `$web` container. Does not grant VM, network, Key Vault, SQL, AKS, App Service, or subscription administration permissions.
- Launch Type: Lab

### Attendee ARM policy guardrail
- Permission Type: azure_custom_arm_policy
- Profile Type: Attendee
- Scope Level: Resource Group scope — the single lab resource group only.
- Permission / file reference: DeploymentPackage/policy-storage-static-website-guardrails.json. Allows the Storage-account-focused lab flow, restricts deployment to the configured region where feasible, and denies VM/VM-related resources and unrelated services.
- Launch Type: Lab

## Cloud Settings
- Learner interface: Azure portal only.
- Command-line access for learners: off — no Azure CLI, Azure PowerShell, or Cloud Shell instructions are used.
- Resource cleanup: on — cleanup deletes the learner-created Storage account and its blobs.
- Resource group deletion by learner: off — learners delete only the Storage account, not the resource group.
- Questions/assessment items: off — this package has 0 inline questions.

## Lab Validation Steps
### Validation 1 — Storage account exists
- Type: Custom Validation
- Step Unique Name (UUID — auto-generated; record the value the portal shows): `<record portal-generated UUID>`
- Name: Storage account exists
- Score: 33
- Script Type: PowerShellV2
- Script path: Validations/StorageAccountExists.ps1
- Parameters: `sub`, `DID`
- Run As: System

### Validation 2 — Static website hosting is enabled
- Type: Custom Validation
- Step Unique Name (UUID — auto-generated; record the value the portal shows): `<record portal-generated UUID>`
- Name: Static website hosting is enabled
- Score: 33
- Script Type: PowerShellV2
- Script path: Validations/StaticWebsiteEnabled.ps1
- Parameters: `sub`, `DID`
- Run As: System

### Validation 3 — Website endpoint is reachable
- Type: Custom Validation
- Step Unique Name (UUID — auto-generated; record the value the portal shows): `<record portal-generated UUID>`
- Name: Website endpoint is reachable
- Score: 34
- Script Type: PowerShellV2
- Script path: Validations/WebsiteEndpointReachable.ps1
- Parameters: `sub`, `DID`
- Run As: System

## Lab Guide
- Lab Guide URL or upload: LabGuidePackage/masterdoc.json
