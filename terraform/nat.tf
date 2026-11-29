# Elastic IP for NAT Gateway
resource "aws_eip" "nat_eip" {
  domain = "vpc"

  tags = {
    Name        = "TravelMemory-NAT-EIP"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

# NAT Gateway in the Public Subnet
resource "aws_nat_gateway" "travelmemory_nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_subnet.id

  tags = {
    Name        = "TravelMemory-NAT-Gateway"
    Environment = "Dev"
    Project     = "TravelMemory"
  }

  depends_on = [aws_internet_gateway.travelmemory_igw]
}

# Private Subnet Default Route through NAT
resource "aws_route" "private_nat_route" {
  route_table_id         = aws_route_table.private_rt.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.travelmemory_nat.id
}