output "vpc_id" {
  value = module.network.vpc_id
}

output "public_subnet_id" {
  value = module.network.public_subnet_id
}

output "private_subnet_id" {
  value = module.network.private_subnet_id
}

output "nat_public_ip" {
  value = module.network.nat_public_ip
}

output "security_group_id" {
  value = module.security.security_group_id
}

output "instance_id" {
  value = module.compute.instance_id
}

output "instance_public_ip" {
  value = module.compute.instance_public_ip
}

output "key_pair_name" {
  value = module.compute.key_pair_name
}
