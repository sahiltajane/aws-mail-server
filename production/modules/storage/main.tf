resource "aws_ebs_volume" "mail_data" {

  availability_zone = var.availability_zone

  size = 100

  type = "gp3"

  encrypted = true

  tags = {
    Name = "${var.project_name}-${var.environment}-mail-data"
  }
}

resource "aws_volume_attachment" "mail_data" {

  device_name = "/dev/sdf"

  volume_id = aws_ebs_volume.mail_data.id

  instance_id = var.instance_id

  force_detach = true
}