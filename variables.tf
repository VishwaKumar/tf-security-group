variable "vnf_vpc_name" {
  description = "vnf_vpc name"
  type        = string
}

variable "vnf_sg_name" {
  description = "vnf-sg name"
  type        = string
}

variable "resource_group" {
  description = "Resource group where the VPC will be created"
  type        = string
  default     = "Default"
}
