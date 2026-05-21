# Day 3 · Lab 3 — Private Endpoints + Private DNS

Lock down a Key Vault and a Storage Account behind Private Endpoints. Stand up matching Private DNS zones and link them to the VNet so name resolution works.

## Learning objectives

- Use `azurerm_private_endpoint` with `private_service_connection`.
- Configure `private_dns_zone_group` on the PE so DNS records are created automatically.
- Link `azurerm_private_dns_zone` to the VNet via `azurerm_private_dns_zone_virtual_network_link`.

## Tasks

1. Create a `pe` subnet (no NSG, no delegation).
2. Two Private DNS zones: `privatelink.vaultcore.azure.net` and `privatelink.blob.core.windows.net`.
3. Link both to the VNet.
4. PE for Key Vault with subresource `vault`.
5. PE for Storage Account with subresource `blob`.

## Hints

- The exact zone names are case-sensitive and per-service. See aka.ms/privatelink-dns.
- Once PEs are in place, the public endpoint may still be open until you set `public_network_access_enabled = false` (Lab 5).

## How to run

```powershell
terraform init
terraform plan  -var "owner=$env:USERNAME"
terraform apply -var "owner=$env:USERNAME"
# explore in the portal
terraform destroy -var "owner=$env:USERNAME"
```

## Where's the solution?

`solutions/lab-3-private-endpoints` — try the task first!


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
