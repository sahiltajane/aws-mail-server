output "instance_id" {
  value = aws_instance.mail.id
}

output "private_ip" {
  value = aws_instance.mail.private_ip
}

output "availability_zone" {
  value = aws_instance.mail.availability_zone
}