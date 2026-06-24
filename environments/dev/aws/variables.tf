variable "cidr_block" {
  default = "10.0.0.0/16"
  type    = string
}

variable "pub-subnet-cidr" {
  default = "10.0.1.0/24"
  type    = string
}

variable "private-subnet-cidr" {
  default = "10.0.2.0/24"
}

variable "route_destination_cidr_block" {
  default = "0.0.0.0/0"
}