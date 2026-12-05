output "ec2_public_ip" {
  description = "Public IPv4 address of the EC2 instance"
  value       = aws_instance.app_server.public_ip
}

output "ssh_command" {
  description = "Command to connect via SSH"
  value       = "ssh -i ~/.ssh/devsecops_ec2_key ubuntu@${aws_instance.app_server.public_ip}"
}
