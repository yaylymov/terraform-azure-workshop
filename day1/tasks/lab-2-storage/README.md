# Day 1 · Lab 2 — Storage Account

Build on Lab 1. Add a Storage Account inside the resource group. Storage account names must be globally unique, so use the `random` provider for a suffix.

## Learning objectives

- Use the `random` provider to generate a unique 4-char suffix.
- Use the `azurerm_storage_account` resource with secure defaults.
- Disable public blob access; require TLS 1.2.

## Tasks

1. Reuse the RG from Lab 1.
2. Add a `random_string` resource (4 chars, lowercase, no special).
3. Add `azurerm_storage_account` with: name `st<workload><env><suffix>`, kind `StorageV2`, replication `LRS`, min TLS 1.2, `allow_nested_items_to_be_public = false`.
4. Output the primary blob endpoint.

## Hints

- Storage account names: 3–24 chars, lowercase letters and digits only.
- Use `lower(replace(...))` to scrub the name — or build it from already-clean inputs.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-2-storage` — try the task first!
