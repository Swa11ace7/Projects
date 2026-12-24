output "bastion_public_ip" { value = aws_instance.bastion.public_ip }
output "backup_private_ip" { value = aws_instance.backup.private_ip }
output "test_client_ip" { value = aws_instance.test_client.public_ip }
output "private_subnet_id" { value = aws_subnet.private.id }
output "vpn_connection_id" { value = aws_vpn_connection.onprem.id }
output "tunnel1_address" { value = aws_vpn_connection.onprem.tunnel1_address }