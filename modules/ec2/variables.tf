variable "instance_name" {
  description = "this is the name of the instance"
  type        = string
}

variable "instance_type" {
  description = "this is the type of the instance"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "this is the ami id of the instance"
  type        = string
}

variable "subnet_id" {
  description = "these are subnets"
  type        = string
}

variable "security_group_ids" {
  description = "these are security groups"
  type        = list(string)
}



