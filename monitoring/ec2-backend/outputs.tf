output "public_ip" {
  value       = aws_instance.pfa_backend.public_ip
  description = "Public IP of the backend EC2 instance"
}
