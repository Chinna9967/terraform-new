resource "aws_security_group" "allow_all" {
    name = var.sg_name
    description = "allowing all ports" 
    #vpc

    ingress {
        description = "Allow all inbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "tcp"
        cidr_blocks = var.sg_cidr # Allow from anywhere (consider restricting this in production)
    }


    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1" # all protocols
        cidr_blocks = var.sg_cidr
    }
  
}