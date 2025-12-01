output "vcn_id" {
  value = oci_core_virtual_network.vcn.id
}

output "web_subnet_id" {
  value = oci_core_subnet.web.id
}

output "app_subnet_id" {
  value = oci_core_subnet.app.id
}

output "db_subnet_id" {
  value = oci_core_subnet.db.id
}

output "web_nsg_id" {
  value = oci_core_network_security_group.web_nsg.id
}

output "app_nsg_id" {
  value = oci_core_network_security_group.app_nsg.id
}