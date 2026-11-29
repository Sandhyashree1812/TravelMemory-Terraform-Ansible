resource "aws_vpc" "travelmemory_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "TravelMemory-VPC"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}