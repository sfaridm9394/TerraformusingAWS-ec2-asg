variable "region" { default = "us-east-1" }

variable "public_subnets" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}

variable "azs" {
  type = list(string)
}

variable "ami" {}
variable "instance_type" {}