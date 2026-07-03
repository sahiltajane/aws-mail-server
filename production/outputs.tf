output "vpc_id" {
  value = module.network.vpc_id
}

output "public_subnet_id" {
  value = module.network.public_subnet_id
}

output "security_group_id" {
  value = module.security.security_group_id
}

output "instance_profile_name" {
  value = module.iam.instance_profile_name
}

output "role_name" {
  value = module.iam.role_name
}

output "instance_id" {
  value = module.compute.instance_id
}

output "private_ip" {
  value = module.compute.private_ip
}

output "availability_zone" {
  value = module.compute.availability_zone
}

output "public_ip" {
  value = module.eip.public_ip
}