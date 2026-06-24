variable "project_name" {
  default = "project-hybrid"
}

variable "location" {
  default = "eastus"
}

variable "vnet-address-space" {
  default = ["10.1.0.0/16"]
}

variable "pub_subnet-address-prefixes" {
  default = ["10.1.1.0/24"]
}
variable "gateway_subnet-address-prefixes" {
  default = ["10.1.255.0/27"]
}
