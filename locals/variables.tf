variable "instance_name" {
  default = "cart"
}

# variable "ami_id" {
#   type = string
#   default = "ami-0b4f379183e5706b9"
# }

variable "instance_type" {
    type = string
    default = "t2.micro"
}

variable "instance_names" {
  type = list   
  default = ["MongoDB", "Catalogue", "Web", "Redis", "User", "Cart", "MySQL", "Shipping", "RabbitMQ", "Payment", "Dispatch"]
}

variable "zone_id" {
  default = "Z076395711MSQ2ORVF678"
}

variable "domain" {
  default = "kpdigital.fun"
}

variable "isPROD" {
  default = false
}