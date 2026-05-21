# Day 2 · Lab 1 — Remote state backend

Bootstrap a Storage Account that will hold remote tfstate, then migrate one of yesterday's labs to use the `azurerm` backend. Use AAD auth — no storage keys.

## Learning objectives

- Understand the chicken-and-egg of backend bootstrap.
- Use `azurerm_storage_container` with `container_access_type = "private"`.
- Configure the `backend "azurerm"` block with `use_azuread_auth = true`.

## Tasks

1. In `bootstrap/` (local state), create: RG `rg-tfstate-<env>`, storage `sttfstate<env><suffix>` with versioning + soft-delete, container `tfstate`.
2. Grant *yourself* the `Storage Blob Data Owner` role on the storage account.
3. In `consumer/`, configure the backend block pointing at the bootstrap output.
4. Run `terraform init` in `consumer/` — it should ask to copy state to remote.
5. Verify in the portal: the blob appears under the container.

## Hints

- If init complains about access, double-check the RBAC role propagation (≈1 min).
- `use_azuread_auth = true` requires you to use `az login` — no SAS or keys needed.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-1-remote-backend` — try the task first!
