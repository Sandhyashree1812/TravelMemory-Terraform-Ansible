# Public Web Server
resource "aws_instance" "web_server" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public_subnet.id
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  key_name                    = "travelmemory-key"
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = true

  root_block_device {
    volume_size = 12
    volume_type = "gp3"
  }

  tags = {
    Name        = "TravelMemory-Web-Server"
    Environment = "Dev"
    Project     = "TravelMemory"
    Role        = "Web"
  }
}

# Private Database Server
resource "aws_instance" "db_server" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.private_subnet.id
  vpc_security_group_ids      = [aws_security_group.db_sg.id]
  key_name                    = "travelmemory-key"
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = false

  root_block_device {
    volume_size = 12
    volume_type = "gp3"
  }

  tags = {
    Name        = "TravelMemory-DB-Server"
    Environment = "Dev"
    Project     = "TravelMemory"
    Role        = "Database"
  }
}