# Public Route Table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.travelmemory_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.travelmemory_igw.id
  }

  tags = {
    Name        = "TravelMemory-Public-RT"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

# Associate Public Route Table with Public Subnet
resource "aws_route_table_association" "public_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

# Private Route Table
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.travelmemory_vpc.id

  tags = {
    Name        = "TravelMemory-Private-RT"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

# Associate Private Route Table with Private Subnet
resource "aws_route_table_association" "private_association" {
  subnet_id      = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_rt.id
}