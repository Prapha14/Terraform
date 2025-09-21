resource "aws_vpc" "this" {
cidr_block = var.vpc_cidr
tags = {
Name = "3tier-vpc"
}
}


# Determine AZs (use provided or fetch 2)
locals {
azs = length(var.azs) >= 2 ? var.azs[0:2] : slice(data.aws_availability_zones.available.names, 0, 2)
}


data "aws_availability_zones" "available" {}


# Create subnets across the two AZs
resource "aws_subnet" "public" {
for_each = zipmap(local.azs, var.public_subnets)
vpc_id = aws_vpc.this.id
cidr_block = each.value
availability_zone = each.key
map_public_ip_on_launch = true
tags = { Name = "public-${each.key}" }
}


resource "aws_subnet" "private_app" {
for_each = zipmap(local.azs, var.private_app_subnets)
vpc_id = aws_vpc.this.id
cidr_block = each.value
availability_zone = each.key
tags = { Name = "private-app-${each.key}" }
}


resource "aws_subnet" "private_db" {
for_each = zipmap(local.azs, var.private_db_subnets)
vpc_id = aws_vpc.this.id
cidr_block = each.value
availability_zone = each.key
tags = { Name = "private-db-${each.key}" }
}


resource "aws_internet_gateway" "igw" {
vpc_id = aws_vpc.this.id
tags = { Name = "3tier-igw" }
}


resource "aws_eip" "nat" {
vpc = true
}