output "my_server_ip" {
  description = "Public ip of instance"
  value       = aws_instance.my_instance_new.public_ip
}
output "instance_type" {
  description = "Instance ID of instance"
  value       = aws_instance.my_instance_new.instance_type
}