resource "aws_instance" "bastion" {
  ami                         = data.aws_ami.linux.id
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_1_id
  key_name                    = aws_key_pair.lab.key_name
  vpc_security_group_ids      = [aws_security_group.bastion.id]
  associate_public_ip_address = true
  tags                        = merge(local.common_tags, { Name = "${var.project_name}-bastion" })
  root_block_device {
    volume_type = "gp2"
    volume_size = 8
  }

  lifecycle {
    ignore_changes = [tags, tags_all, volume_tags, root_block_device]
  }

}

resource "aws_instance" "backup" {
  ami                    = data.aws_ami.linux.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private.id
  key_name               = aws_key_pair.lab.key_name
  vpc_security_group_ids = [aws_security_group.backup.id]
  tags                   = merge(local.common_tags, { Name = "${var.project_name}-backup" })
  root_block_device {
    volume_type = "gp2"
    volume_size = 8
  }
  lifecycle {
    ignore_changes = [tags, tags_all, volume_tags, root_block_device]
  }
}

resource "aws_instance" "test_client" {
  ami                         = data.aws_ami.linux.id
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_1_id
  key_name                    = aws_key_pair.lab.key_name
  vpc_security_group_ids      = [aws_security_group.client.id]
  associate_public_ip_address = true
  tags                        = merge(local.common_tags, { Name = "${var.project_name}-test-client" })
  root_block_device {
    volume_type = "gp2"
    volume_size = 8
  }
  lifecycle {
    ignore_changes = [tags, tags_all, volume_tags, root_block_device]
  }
}
