variable "vpc_id" {
    description = "this is id of the vpc"
    type = string
}

variable "allowed_ports" {
    description = "this is for ports"
    type = list(number)
    default = [ 22, 443, 80 ]
}

