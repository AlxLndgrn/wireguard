# VCN

resource "oci_core_vcn" "vcn" {
  display_name   = "Wireguard-VCN"
  compartment_id = var.compartment_ocid
  cidr_blocks    = ["192.168.0.0/20"]
  dns_label      = "wireguard"
}


# GATEWAY

resource "oci_core_internet_gateway" "gateway" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn.id
}


# ROUTE TABLE

resource "oci_core_default_route_table" "route_table" {
  manage_default_resource_id = oci_core_vcn.vcn.default_route_table_id
  route_rules {
    destination       = "0.0.0.0/0"
    network_entity_id = oci_core_internet_gateway.gateway.id
  }
}


# SUBNET

resource "oci_core_subnet" "subnet" {
  display_name      = "Wireguard-Subnet"
  compartment_id    = var.compartment_ocid
  cidr_block        = "192.168.1.0/24"
  vcn_id            = oci_core_vcn.vcn.id
  security_list_ids = [oci_core_security_list.security_list.id]
}

# SECURITY LIST

resource "oci_core_security_list" "security_list" {
  display_name   = "Wireguard-Security-List"
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn.id

  egress_security_rules {
    destination = "0.0.0.0/0"
    protocol    = "all"
  }

  # (Optional) Change SSH port
  ingress_security_rules {
    source   = "0.0.0.0/0"
    protocol = "6"
    tcp_options {
      min = 45622
      max = 45622
    }
  }

  ingress_security_rules {
    source   = "0.0.0.0/0"
    protocol = "1"
  }

  # UDP Wireguard
  ingress_security_rules {
    source   = "0.0.0.0/0"
    protocol = "17"
    udp_options {
      min = 58036
      max = 58036
    }
  }

  # UDP Transmission
  ingress_security_rules {
    source   = "0.0.0.0/0"
    protocol = "17"
    udp_options {
      min = 51413
      max = 51413
    }
  }

  # TCP Transmission
  ingress_security_rules {
    source   = "0.0.0.0/0"
    protocol = "6"
    tcp_options {
      min = 51413
      max = 51413
    }
  }
}
