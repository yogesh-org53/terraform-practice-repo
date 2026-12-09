output "vpc_id" {
  description = "Value of vpc ID"
  value       = aws_vpc.this.id
}
output "vpc_cidr" {
  value = aws_vpc.this.cidr_block
}
output "subnet_id" {
  description = "Public Subnet ID"
  value       = aws_subnet.public_subnet.id
}