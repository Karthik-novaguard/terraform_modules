variable "vpc_cidr" {
  description = "this is the cidr block for vpc"
  type        = string
}

variable "public_subnet_cidr" {
  description = "cidr for public subnet "
  type        = string
}

variable "private_subnet_cidr" {
  description = "cidr for private"
  type        = string
}

variable "az" {
  description = "zones for vpc subnets"
  type        = string
}

