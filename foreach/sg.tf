resource "aws_security_group" "sg-roboshop" {
    name                = "roboshop"
    description         = "Security Group for roboshop"

    dynamic "ingress" {
        for_each = var.ingress
        content {
            from_port   = ingress.value
            to_port     = ingress.value
            protocol    = "tcp"
            cidr_blocks = each.sg_cidr
        }
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = [ "0.0.0.0/0" ]
    }

    tags = {
      Name = "roboshop"
    }
    
}