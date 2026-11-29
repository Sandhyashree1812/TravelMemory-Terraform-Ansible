# Web Server Security Group
resource "aws_security_group" "web_sg" {
  name        = "TravelMemory-Web-SG"
  description = "Security group for public TravelMemory web server"
  vpc_id      = aws_vpc.travelmemory_vpc.id

  ingress {
    description = "SSH from administrator IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["183.83.227.126/32"]
  }

  ingress {
    description = "HTTP from internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS from internet"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "TravelMemory-Web-SG"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

# Database Security Group
resource "aws_security_group" "db_sg" {
  name        = "TravelMemory-DB-SG"
  description = "Security group for private MongoDB server"
  vpc_id      = aws_vpc.travelmemory_vpc.id

  ingress {
    description     = "SSH only from web server"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.web_sg.id]
  }

  ingress {
    description     = "MongoDB only from web server"
    from_port       = 27017
    to_port         = 27017
    protocol        = "tcp"
    security_groups = [aws_security_group.web_sg.id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "TravelMemory-DB-SG"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}