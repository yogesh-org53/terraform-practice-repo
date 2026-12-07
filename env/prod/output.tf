output "public_ip" {
  description = "Public ip of instance"
  value       = module.web.my_server_ip
}