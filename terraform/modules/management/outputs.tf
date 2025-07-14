output "instance_id" {
  description = "ID of the management instance"
  value       = aws_instance.management.id
}

output "private_ip" {
  description = "Private IP of the management instance"
  value       = aws_instance.management.private_ip
}

output "public_ip" {
  description = "Public IP of the management instance"
  value       = aws_instance.management.public_ip
}

output "instance_arn" {
  description = "ARN of the management instance"
  value       = aws_instance.management.arn
}