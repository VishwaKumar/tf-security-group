terraform {
  required_providers {
    ibm = {
      source = "IBM-Cloud/ibm"
      version = "1.39.1"
    }
  }
}

provider "ibm" {
  region                = "us-east"
  ibmcloud_timeout      = 300
}

//security group
resource "ibm_is_vpc" "vnf_vpc" {
  name           = var.vnf_vpc_name
  resource_group = var.resource_group
}

//security group
resource "ibm_is_security_group" "vnf_security_group" {
  name           = var.vnf_sg_name
  vpc            = ibm_is_vpc.vnf_vpc.id
}

//security group rule to allow ssh all for management
resource "ibm_is_security_group_rule" "vnf_sg_allow_ssh" {
  depends_on = [ibm_is_security_group.vnf_security_group]
  group     = ibm_is_security_group.vnf_security_group.id
  direction = "inbound"
  remote     = "0.0.0.0/0"
  tcp {
    port_min = 22
    port_max = 22
  }
}

//security group rule to allow https all for management
resource "ibm_is_security_group_rule" "vnf_sg_rule_in_all" {
  depends_on = [ibm_is_security_group_rule.vnf_sg_allow_ssh]
  group     = ibm_is_security_group.vnf_security_group.id
  direction = "inbound"
  remote    = "0.0.0.0/0"
  tcp {
    port_min = 443
    port_max = 443
  }
}
