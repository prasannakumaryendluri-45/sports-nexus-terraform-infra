resource "aws_instance" "sonarqube" {
  ami                    = var.ami_id
  instance_type          = "m7i-flex.large"
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.sg_id]

  key_name = var.key_name

  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }

  tags = {
    Name = "sonarqube-server"
  }
}
