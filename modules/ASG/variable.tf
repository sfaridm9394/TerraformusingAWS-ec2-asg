variable "ami" {}
variable "instance_type" {}
variable "ec2_sg" {}
variable "private_subnets" { type = list(string) }
variable "target_group_arn" {}