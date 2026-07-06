#Subnet outputs

output "public_subnet_ids" {
  value       = aws_subnet.public_subnet[*].id
  description = "ID of the created public subnet"
}

output "private_subnet_ids" {
  value       = aws_subnet.private_subnet[*].id
  description = "ID of the created private subnet"
}