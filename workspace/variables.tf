variable "project" {
  type    = string
  default = "roboshop"
}

variable "environment" {
  type = map(any)
  default = {
    dev  = "dev"
    prod = "prod"
  }
}

variable "ami" {
  type    = string
  default = "ami-0220d79f3f480ecf5"
}

variable "instance_type" {
  type = map(any)
  default = {
    dev  = "t3.micro"
    prod = "t3.small"
  }
}

variable "common_tags" {
  type = map(any)
  default = {
    Name      = "terraform"
    Project   = "roboshop"
    Terraform = "true"
  }
}

variable "ingress_from_port" {
  type    = number
  default = 0
}

variable "ingress_to_port" {
  type    = number
  default = 0
}

variable "egress_from_port" {
  type    = number
  default = 0
}

variable "egress_to_port" {
  type    = number
  default = 0
}

variable "protocol" {
  type    = string
  default = "-1"
}

variable "cidr_blocks" {
  type    = list(any)
  default = ["0.0.0.0/0"]
}