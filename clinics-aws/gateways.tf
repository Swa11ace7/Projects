resource "aws_eip" "nat" {
  domain = "vpc"
  tags   = merge(local.common_tags, { Name = "${var.project_name}-nat-eip" })
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = var.public_subnet_1_id
  depends_on    = [data.aws_internet_gateway.existing]
  tags          = merge(local.common_tags, { Name = "${var.project_name}-nat" })
lifecycle {
  ignore_changes = [tags, tags_all]
}
}