resource "aws_internet_gateway" "travelmemory_igw" {
  vpc_id = aws_vpc.travelmemory_vpc.id

  tags = {
    Name        = "TravelMemory-IGW"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}