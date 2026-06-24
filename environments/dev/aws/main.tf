resource "aws_vpc" "main" {
  cidr_block           = var.cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "aws-hybrid-vpc"
  }
}

resource "aws_subnet" "public-subnet" {
  vpc_id                  = aws_vpc.main.id
  map_public_ip_on_launch = true
  cidr_block              = var.pub-subnet-cidr
  tags = {
    Name = "hybrid-public-subnet"
  }
}

resource "aws_subnet" "private-subnet" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.private-subnet-cidr
  tags = {
    Name = "hybrid-private-subnet"
  }
}

resource "aws_internet_gateway" "hybrid-igw" {
  vpc_id = aws_vpc.main.id
}

resource "aws_route_table" "hybrid-route-table" {
  vpc_id = aws_vpc.main.id

}

resource "aws_route" "hybrid-route" {
  destination_cidr_block = var.route_destination_cidr_block
  gateway_id             = aws_internet_gateway.hybrid-igw.id
  route_table_id         = aws_route_table.hybrid-route-table.id
}

resource "aws_route_table_association" "hybrid-route-table-association" {
  route_table_id = aws_route_table.hybrid-route-table.id
  subnet_id      = aws_subnet.public-subnet.id
}
