resource "aws_vpn_gateway" "vgw" {
  vpc_id = var.vpc_id
  tags   = merge(local.common_tags, { Name = "${var.project_name}-vgw" })
}

resource "aws_customer_gateway" "onprem" {
  bgp_asn    = var.customer_gateway_bgp_asn
  ip_address = var.customer_gateway_ip
  type       = "ipsec.1"
  tags       = merge(local.common_tags, { Name = "${var.project_name}-cgw" })
}

resource "aws_vpn_connection" "onprem" {
  vpn_gateway_id      = aws_vpn_gateway.vgw.id
  customer_gateway_id = aws_customer_gateway.onprem.id
  type                = "ipsec.1"
  static_routes_only  = true
  tags                = merge(local.common_tags, { Name = "${var.project_name}-vpn" })
}

resource "aws_vpn_connection_route" "onprem" {
  vpn_connection_id      = aws_vpn_connection.onprem.id
  destination_cidr_block = var.onprem_cidr
}