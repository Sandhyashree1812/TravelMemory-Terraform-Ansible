output "web_server_public_ip" {
  description = "Public IP address of TravelMemory web server"
  value       = aws_instance.web_server.public_ip
}

output "web_server_public_dns" {
  description = "Public DNS of TravelMemory web server"
  value       = aws_instance.web_server.public_dns
}

output "db_server_private_ip" {
  description = "Private IP address of MongoDB server"
  value       = aws_instance.db_server.private_ip
}

output "vpc_id" {
  description = "TravelMemory VPC ID"
  value       = aws_vpc.travelmemory_vpc.id
}