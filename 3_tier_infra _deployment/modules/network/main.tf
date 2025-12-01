resource "oci_core_virtual_network" "vcn" {
  compartment_id = var.compartment_id
  display_name   = "3-tier-vcn"
  cidr_block     = var.vcn_cidr
}

resource "oci_core_subnet" "web" {
  cidr_block      = var.web_subnet_cidr
  compartment_id  = var.compartment_id
  vcn_id          = oci_core_virtual_network.vcn.id
  display_name    = "web-subnet"
  route_table_id  = oci_core_route_table.public_rt.id
}

resource "oci_core_subnet" "app" {
  cidr_block      = var.app_subnet_cidr
  compartment_id  = var.compartment_id
  vcn_id          = oci_core_virtual_network.vcn.id
  display_name    = "app-subnet"
  route_table_id  = oci_core_route_table.private_rt.id
}

resource "oci_core_subnet" "db" {
  cidr_block      = var.db_subnet_cidr
  compartment_id  = var.compartment_id
  vcn_id          = oci_core_virtual_network.vcn.id
  display_name    = "db-subnet"
  route_table_id  = oci_core_route_table.private_rt.id
}

resource "oci_core_internet_gateway" "igw" {
  compartment_id = var.compartment_id
  vcn_id         = oci_core_virtual_network.vcn.id
  display_name   = "igw"
}

resource "oci_core_nat_gateway" "ngw" {
  compartment_id = var.compartment_id
  vcn_id         = oci_core_virtual_network.vcn.id
  display_name   = "ngw"
}

resource "oci_core_route_table" "public_rt" {
  compartment_id = var.compartment_id
  vcn_id         = oci_core_virtual_network.vcn.id
  display_name   = "public_rt"

  route_rules {
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
    network_entity_id = oci_core_internet_gateway.igw.id
  }
}

resource "oci_core_route_table" "private_rt" {
  compartment_id = var.compartment_id
  vcn_id         = oci_core_virtual_network.vcn.id
  display_name   = "private_rt"

  route_rules {
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
    network_entity_id = oci_core_nat_gateway.ngw.id
  }
}

resource "oci_core_network_security_group" "web_nsg" {
  compartment_id = var.compartment_id
  vcn_id         = oci_core_virtual_network.vcn.id
  display_name   = "web_nsg"
}

resource "oci_core_network_security_group_security_rule" "web_ingress_all" {
  direction                 = "INGRESS"
  network_security_group_id = oci_core_network_security_group.web_nsg.id
  protocol                  = "all"
  source                    = "0.0.0.0/0"
  source_type               = "CIDR_BLOCK"
}

resource "oci_core_network_security_group_security_rule" "web_egress_all" {
  direction                  = "EGRESS"
  network_security_group_id  = oci_core_network_security_group.web_nsg.id
  protocol                   = "all"
  destination                = "0.0.0.0/0"
  destination_type           = "CIDR_BLOCK"
}

resource "oci_core_network_security_group" "app_nsg" {
  compartment_id = var.compartment_id
  vcn_id         = oci_core_virtual_network.vcn.id
  display_name   = "app_nsg"
}

resource "oci_core_network_security_group_security_rule" "app_ingress_all" {
  direction                 = "INGRESS"
  network_security_group_id = oci_core_network_security_group.app_nsg.id
  protocol                  = "all"
  source                    = "0.0.0.0/0"
  source_type               = "CIDR_BLOCK"
}

resource "oci_core_network_security_group_security_rule" "app_egress_all" {
  direction                  = "EGRESS"
  network_security_group_id  = oci_core_network_security_group.app_nsg.id
  protocol                   = "all"
  destination                = "0.0.0.0/0"
  destination_type           = "CIDR_BLOCK"
}



