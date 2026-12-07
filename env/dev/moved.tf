moved {
  from = aws_vpc.this
  to   = module.network.aws_vpc.this
}
moved {
  from = aws_subnet.public
  to   = module.network.aws_subnet.public_subnet
}
moved {
  from = aws_internet_gateway.gw
  to   = module.network.aws_internet_gateway.igw
}
moved {
  from = aws_route_table.rt
  to   = module.network.aws_route_table.rt_public
}
moved {
  from = aws_route_table_association.rta
  to   = module.network.aws_route_table_association.rta_public
}
moved {
  from = aws_instance.my_instance
  to   = module.web.aws_instance.my_instance_new
}
moved {
  from = aws_security_group.allow_http
  to   = module.web.aws_security_group.allow_http
}