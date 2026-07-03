output "public_ip" {
  value = aws_eip.mail.public_ip
}

output "allocation_id" {
  value = aws_eip.mail.allocation_id
}