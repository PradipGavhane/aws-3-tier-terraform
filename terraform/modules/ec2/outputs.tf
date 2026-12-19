output "instance_id" {
  description = "ID of the EC2 application server"
  value       = aws_instance.app.id
}

output "private_ip" {
  description = "Private IP address of the EC2 server"
  value       = aws_instance.app.private_ip
}

output "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  value       = data.aws_ami.amazon_linux.id
}