resource "aws_instance" "myinstance" {

  instance_type          = var.instance_type
  ami                    = var.ami_id
  vpc_security_group_ids = var.security_group_ids
  subnet_id              = var.subnet_id

  tags = {
    name = var.instance_name
  }
}
