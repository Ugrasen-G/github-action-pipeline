variable "rgs" {
  description = "Resource groups"
  type = map(object({
    name     = string
    location = string
    managed_by = string
    tags = map(string)
  }))
}
variable "stg" {
  description = "Storage accounts"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}
variable "vnet" {
  description = "Virtual networks"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}
variable "subnet" {
  description = "Subnets"
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "security_group" {
  description = "Security Group"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    nic_name            = list(string)
  }))
}

variable "security_rules" {
  description = "Security Rules"
  type = map(object({
    name                = string
    resource_group_name = string
    network_security_group_name = string
    priority            = number
    direction           = string
    access              = string
    protocol            = string
    source_port_range   = string
    destination_port_range = string
    source_address_prefix  = string
    destination_address_prefix = string
  }))
}


variable "keyvault" {
  description = "Key Vault"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    key_name           = string
    key_username       = string 
    sku_name           = string
  }))
}

# variable "nic_name" {}
variable "natgw" {
  description = "NAT gateways"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  
  }))
}


variable "nic" {
  description = "Network interfaces"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_name           = string
    virtual_network_name   = string
    public_ip_name          = string
  }))
}

variable "bastion_host" {
  description = "Bastion host"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    virtual_network_name = string
  }))
}
variable "linuxvm" {
  description = "Linux VM"
  type = map(object({
    name                = string
    nic_name           = string
    location            = string
    resource_group_name = string
    virtual_network_name = string
    key_username           = string
    admin_username      = string
    key_password      = string
    size                = string
    vault_name          = string
  }))
}
variable "postgresql" {
  description = "PostgreSQL database"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    virtual_network_name = string
    subnet_name           = string

  }))
}
variable "bastionpublicip" {
  description = "Bastion public IP"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    allocation_method   = string
  }))
}
variable "appgw" {
  description = "Application Gateway"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    virtual_network_name = string
    appgw_nic_name       = string
  }))
}



variable "vm_username" {
  description = "vm username"
  type        = string
  sensitive   = true
}

variable "vm_password" {
  description = "vm password"
  type        = string
  sensitive   = true
}
variable "dns_zone" {
  description = "DNS Zone"
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    record_name         = string
    ttl                 = number
    records             = list(string)
  }))
}