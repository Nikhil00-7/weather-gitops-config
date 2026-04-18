

resource "aws_vpc" "vpc" {

  cidr_block           = var.cidr_block
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = var.vpc_name
    Environment = var.environment
  }
}



data "aws_availability_zones" "multiple_zones" {
  state = "available"
}

resource "aws_subnet" "private_subnets" {

  vpc_id = aws_vpc.vpc.id

  count = length(data.aws_availability_zones.multiple_zones.names)

  cidr_block = cidrsubnet(aws_vpc.vpc.cidr_block, 8, count.index)

  availability_zone = data.aws_availability_zones.multiple_zones.names[count.index]

  tags = {
    Name        = "private-subnet-${count.index}"
    Environment = var.environment
  }
}



resource "aws_subnet" "public_subnets" {

  vpc_id = aws_vpc.vpc.id

  count = length(data.aws_availability_zones.multiple_zones.names)

  cidr_block = cidrsubnet(aws_vpc.vpc.cidr_block, 8, count.index + 10)

  availability_zone = data.aws_availability_zones.multiple_zones.names[count.index]

  tags = {
    Name        = "public-subnet-${count.index}"
    Environment = var.environment
  }
}


resource "aws_route_table" "private_route_table" {

  vpc_id = aws_vpc.vpc.id

  tags = {
    Name        = "private-route-table"
    Environment = var.environment
  }
}

resource "aws_route_table" "public_route_table" {

  vpc_id = aws_vpc.vpc.id

  tags = {
    Name        = "public-route-table"
    Environment = var.environment
  }
}



resource "aws_route_table_association" "public_route_table_association" {

  count = length(aws_subnet.public_subnets)

  route_table_id = aws_route_table.public_route_table.id
  subnet_id      = aws_subnet.public_subnets[count.index].id
}

resource "aws_route_table_association" "private_route_table_association" {

  count = length(aws_subnet.private_subnets)

  route_table_id = aws_route_table.private_route_table.id
  subnet_id      = aws_subnet.private_subnets[count.index].id
}



resource "aws_internet_gateway" "internet_gateway" {

  vpc_id = aws_vpc.vpc.id

  tags = {
    Name        = "internet-gateway"
    Environment = var.environment
  }
}



resource "aws_eip" "nat_eip" {
  domain = "vpc"
}



resource "aws_nat_gateway" "nat_gateway" {

  allocation_id = aws_eip.nat_eip.id

  subnet_id = aws_subnet.public_subnets[0].id

  tags = {
    Name        = "nat-gateway"
    Environment = var.environment
  }
}



resource "aws_route" "public_route" {

  route_table_id         = aws_route_table.public_route_table.id
  destination_cidr_block = "0.0.0.0/0"

  gateway_id = aws_internet_gateway.internet_gateway.id
}

resource "aws_route" "private_route" {

  route_table_id         = aws_route_table.private_route_table.id
  destination_cidr_block = "0.0.0.0/0"

  nat_gateway_id = aws_nat_gateway.nat_gateway.id
}