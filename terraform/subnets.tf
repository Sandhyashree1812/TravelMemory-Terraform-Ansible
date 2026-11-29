# Public Subnet - Web/Application Server
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.travelmemory_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name        = "TravelMemory-Public-Subnet"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

# Private Subnet - Database Server
resource "aws_subnet" "private_subnet" {
  vpc_id                  = aws_vpc.travelmemory_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = false

  tags = {
    Name        = "TravelMemory-Private-Subnet"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}