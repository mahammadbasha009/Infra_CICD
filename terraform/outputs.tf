output "ec2_public_ip" {
  description = "Public IP Address of EC2"
  value       = aws_instance.web.public_ip
}

output "instance_id" {
  value = aws_instance.web.id
}