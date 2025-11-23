output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.web.public_ip
}

output "instance_public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.web.public_dns
}

output "instance_type" {
  description = "Instance type of the EC2 instance"
  value       = aws_instance.web.instance_type
}

output "ami_id" {
  description = "AMI ID used for the instance"
  value       = aws_instance.web.ami
}

output "ssh_command" {
  description = "Command to SSH into the instance"
  value       = "ssh -i ~/.ssh/terraform-lab-key ec2-user@${aws_instance.web.public_ip}"
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.allow_ssh.id
}
