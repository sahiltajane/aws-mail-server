resource "aws_eip" "mail" {

  domain = "vpc"

  tags = {
    Name = "${var.project_name}-${var.environment}-mail-eip"
  }
}

resource "aws_eip_association" "mail" {

  allocation_id = aws_eip.mail.id

  instance_id = var.instance_id

}