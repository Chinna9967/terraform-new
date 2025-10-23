variable "instance_name" {
  default = "cart"
}

variable "ami_id" {
  type = string
  default = "ami-0b4f379183e5706b9"
}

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

variable "instances" {
  type = map  
  default = {
    MongoDB = "t3.medium"
    MySQL = "t3.medium"
    Catalogue = "t2.micro"
    Redis = "t2.micro"
    User = "t2.micro"
    Cart = "t2.micro"
    Shipping = "t2.micro"
    RabbitMQ = "t2.micro"
    Web = "t2.micro"
  }
}

variable "ingress" {
  type = list
  default = [
    {
      from_port = 80
      to_port = 80
      description = "allowing port 80 from public"
      protocol = "tcp"
      cidr_block = ["0.0.0.0/0"]
    },
    {
      from_port = 443
      to_port = 443
      description = "allowing port 80 from public"
      protocol = "tcp"
      cidr_block = ["0.0.0.0/0"]
    },
    {
      from_port = 22
      to_port = 22
      description = "allowing port 80 from public"
      protocol = "tcp"
      cidr_block = ["0.0.0.0/0"]
    }
  ]
}

variable "sg_cidr" {
  type = list  
  default = ["0.0.0.0/0"]
}
