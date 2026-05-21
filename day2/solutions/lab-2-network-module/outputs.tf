output "hub_vnet_id" { value = module.hub_network.vnet_id }
output "spoke_subnets" { value = module.spoke_network.subnet_ids }
