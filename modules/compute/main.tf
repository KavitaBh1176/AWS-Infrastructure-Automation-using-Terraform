resource "aws_key_pair" "main_keypair" {
  key_name   = var.key_name
  public_key = file(pathexpand(var.public_key_path))

  tags = {
    Name = var.key_name
  }
}

resource "aws_instance" "web" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  associate_public_ip_address = true
  key_name                    = aws_key_pair.main_keypair.key_name
  vpc_security_group_ids      = var.security_group_ids
  user_data                   = var.user_data

  tags = {
    Name = "web-instance"
  }
}
