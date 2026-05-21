# network module

Deploys a VNet with N subnets.

## Inputs

| Name | Type | Description |
|------|------|-------------|
| name | string | Suffix used for vnet/subnet names. |
| resource_group_name | string | RG into which resources are placed. |
| location | string | Azure region. |
| address_space | list(string) | VNet CIDR(s). |
| subnets | map(object({ cidr = string })) | Subnets keyed by short name. |
| tags | map(string) | Tags to apply. |
