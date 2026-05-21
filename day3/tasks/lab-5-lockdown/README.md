# Day 3 · Lab 5 — Lock down public access

Take the resources from earlier labs and flip every `public_network_access_enabled` to `false`. Test from your laptop that public access is gone — and from a Bastion VM in the VNet that private access still works.

## Learning objectives

- Toggle `public_network_access_enabled = false` on Key Vault, Storage and Cosmos.
- Confirm `curl` from your laptop fails for the public FQDN.
- Confirm name resolution from the VNet returns a 10.x address.

## Tasks

1. Update KV, Storage and Cosmos resources from Lab 3.
2. Deploy an Azure Bastion + jump VM in the VNet (or use Azure Cloud Shell from the portal).
3. From the VM: `nslookup <kv>.vault.azure.net` should resolve to a private IP.
4. Try `curl` for the storage blob endpoint — should hit `10.60.10.x`.

## Hints

- Some PaaS need `public_network_access_enabled` AND `network_acls { default_action = "Deny" }`.
- If you locked yourself out of state operations, temporarily add your IP to network_acls.ip_rules.

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-5-lockdown` — try the task first!


## Continuity (upstream state)

In a real estate this lab consumes day2.platform-services.tfstate outputs via `terraform_remote_state` instead of recreating the RG/VNet/LAW. To wire it up:

```hcl
data "terraform_remote_state" "platform" {
  backend = "azurerm"
  config = {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "<your bootstrap SA>"
    container_name       = "tfstate"
    key                  = "day2.platform-services.tfstate"
  }
}
```

Then reference `data.terraform_remote_state.platform.outputs.resource_group_name` etc. in place of locally-declared resources.
