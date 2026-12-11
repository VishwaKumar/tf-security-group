output "vpc_id" {
  description = "ID of the VPC created for the VNF"
  value       = ibm_is_vpc.vnf_vpc.id
}

output "vpc_crn" {
  description = "CRN of the VPC created for the VNF"
  value       = ibm_is_vpc.vnf_vpc.crn
}

output "security_group_id" {
  description = "ID of the VNF security group"
  value       = ibm_is_security_group.vnf_security_group.id
}

output "security_group_crn" {
  description = "CRN of the VNF security group"
  value       = ibm_is_security_group.vnf_security_group.crn
}

output "sg_rule_ssh_id" {
  description = "ID of the inbound SSH (port 22) security group rule"
  value       = ibm_is_security_group_rule.vnf_sg_allow_ssh.rule_id
}

output "sg_rule_https_id" {
  description = "ID of the inbound HTTPS (port 443) security group rule"
  value       = ibm_is_security_group_rule.vnf_sg_rule_in_all.rule_id
}

# Object output: the same shape as the customer's workload_pipeline_ids.
# The API returns type ["object", {...}] and an object value.
output "resource_ids" {
  description = "Object output used to test CLI decoding of non-string output values"
  value = {
    vpc            = ibm_is_vpc.vnf_vpc.id
    security_group = ibm_is_security_group.vnf_security_group.id
  }
}

# Second object output, like the customer's workload_pipeline_dashboard_urls.
output "resource_urls" {
  description = "Object output with string values"
  value = {
    vpc            = "https://cloud.ibm.com/vpc-ext/network/vpcs/${ibm_is_vpc.vnf_vpc.id}"
    security_group = "https://cloud.ibm.com/vpc-ext/network/securityGroups/${ibm_is_security_group.vnf_security_group.id}"
  }
}

# List, number and bool outputs, so every non-string shape is tested.
output "sg_rule_ids" {
  description = "List output (type [\"tuple\", ...])"
  value       = [
    ibm_is_security_group_rule.vnf_sg_allow_ssh.rule_id,
    ibm_is_security_group_rule.vnf_sg_rule_in_all.rule_id,
  ]
}

output "sg_rule_count" {
  description = "Number output"
  value       = 2
}

output "sg_ssh_enabled" {
  description = "Bool output"
  value       = true
}
