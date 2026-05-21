# Day 1 · Lab 3 — Monitoring foundations

Deploy a Log Analytics Workspace and a workspace-based Application Insights resource. Wire diagnostic settings from Lab 2's storage account into the LAW.

## Learning objectives

- Create a LAW with PerGB2018 SKU and 30-day retention.
- Create a workspace-based Application Insights pointing at the LAW.
- Configure an `azurerm_monitor_diagnostic_setting` on the storage account.

## Tasks

1. Reuse the resource group and storage account from earlier labs.
2. Add `azurerm_log_analytics_workspace`.
3. Add `azurerm_application_insights` with `application_type = "web"` and `workspace_id`.
4. Add a diagnostic setting on the storage account that streams the `StorageWrite` log category to the LAW.

## Hints

- Workspace-based App Insights is the only supported model for new deployments.
- The storage diagnostic setting must target the *blob* sub-resource — `storage_account_id/blobServices/default`.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-3-monitoring` — try the task first!
