moved {
  from = aws_vpc.main
  to   = module.network.aws_vpc.main
}

moved {
  from = aws_subnet.public
  to   = module.network.aws_subnet.public
}

moved {
  from = aws_subnet.private
  to   = module.network.aws_subnet.private
}

moved {
  from = aws_internet_gateway.igw
  to   = module.network.aws_internet_gateway.igw
}

moved {
  from = aws_internet_gateway_attachment.igw_attachment
  to   = module.network.aws_internet_gateway_attachment.igw_attachment
}

moved {
  from = aws_route_table.public
  to   = module.network.aws_route_table.public
}

moved {
  from = aws_route_table_association.public
  to   = module.network.aws_route_table_association.public
}

moved {
  from = aws_eip.nat
  to   = module.network.aws_eip.nat
}

moved {
  from = aws_nat_gateway.public
  to   = module.network.aws_nat_gateway.public
}

moved {
  from = aws_route_table.private
  to   = module.network.aws_route_table.private
}

moved {
  from = aws_route_table_association.private
  to   = module.network.aws_route_table_association.private
}

moved {
  from = aws_security_group.web-sg
  to   = module.security.aws_security_group.web-sg
}

moved {
  from = aws_key_pair.main_keypair
  to   = module.compute.aws_key_pair.main_keypair
}

moved {
  from = aws_instance.web
  to   = module.compute.aws_instance.web
}
