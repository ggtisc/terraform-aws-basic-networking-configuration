# Main Modules

# VPC Module
module "vpc_00002" {
  source         = "./vpc"
  vpc_cidr_block = var.vpc_cidr_block
  vpc_tags       = var.vpc_tags
}

# Subnet Module
module "subnets_00002" {
  source                    = "./subnet"
  subnet_vpc_id             = module.vpc_00002.vpc_id
  public_subnet_cidr_block  = var.public_subnet_cidr_block
  private_subnet_cidr_block = var.private_subnet_cidr_block
  subnet_availability_zone  = data.aws_availability_zones.available.names
  subnet_tags               = var.vpc_tags
}

# Internet Gateway Module
module "internet_gateway_00002" {
  source                  = "./internet_gateway"
  internet_gateway_vpc_id = module.vpc_00002.vpc_id
  internet_gateway_tags   = var.internet_gateway_tags
  depends_on     = [ module.vpc_00002 ]
}

# Route Table Module
module "route_table_00002" {
  source                          = "./route_table"
  route_table_vpc_id              = module.vpc_00002.vpc_id
  route_table_internet_gateway_id = module.internet_gateway_00002.internet_gateway_id
  route_table_public_subnet_ids   = module.subnets_00002.public_subnet_ids
  route_table_tags                = var.route_table_tags
  depends_on                      = [module.subnets_00002, module.internet_gateway_00002]
}