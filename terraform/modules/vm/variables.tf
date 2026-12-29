variable "name" {
  description = "VM name, for example vm-web-1"
  type        = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "ssh_public_key" {
  description = "SSH public key content"
  type        = string
}

variable "custom_data" {
  description = "Base64 encoded cloud-init data"
  type        = string
  default     = null
}

variable "attach_to_lb" {
  description = "Attach the NIC to a load balancer backend pool and NAT rule"
  type        = bool
  default     = false
}

variable "backend_pool_id" {
  type    = string
  default = null
}

variable "nat_rule_id" {
  type    = string
  default = null
}

variable "tags" {
  type    = map(string)
  default = {}
}