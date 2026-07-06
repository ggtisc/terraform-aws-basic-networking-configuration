# Module Outputs

# VPC outputs
output "vpc_id" {
  value       = module.vpc_00002.vpc_id
  description = "VPC id"
}

# Subnet outputs
output "public_subnets" {
  value = module.subnets_00002.public_subnet_ids
  description = "public subnets"
}

output "private_subnets" {
  value = module.subnets_00002.private_subnet_ids
  description = "private subnets"
}

# Internet Gateway outputs
output "internet_gateway_id" {
  value       = module.internet_gateway_00002.internet_gateway_id
  description = "Internet Gateway id"
}

# Route Table outputs
output "route_table_id" {
  value       = module.route_table_00002.route_table_id
  description = "Route Table id"
}