output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web_instance.id
}

output "public_ip" {
  description = "Public IP address"
  value       = aws_instance.web_instance.public_ip
}

output "private_ip" {
  description = "Private IP address"
  value       = aws_instance.web_instance.private_ip
}
