resource "aws_network_acl" "private" {
  vpc_id     = var.vpc_id
  subnet_ids = [aws_subnet.private.id]
  tags       = merge(local.common_tags, { Name = "${var.project_name}-private-nacl" })

  ingress {
    rule_no    = 100
    protocol   = "-1"
    action     = "allow"
    cidr_block = var.vpc_cidr
    from_port  = 0
    to_port    = 0
  }

  ingress {
    rule_no    = 110
    protocol   = "-1"
    action     = "allow"
    cidr_block = var.onprem_cidr
    from_port  = 0
    to_port    = 0
  }

  ingress {
    rule_no    = 120
    protocol   = "tcp"
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 1024
    to_port    = 65535
  }

  egress {
    rule_no    = 100
    protocol   = "-1"
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 0
    to_port    = 0
  }
}