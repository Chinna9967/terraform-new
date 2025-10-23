# resource "aws_route53_record" "record" {
#   count = 10
#   zone_id = var.zone_id
#   name    = "${var.instance_names[count.index]}.${var.domain}"
#   type    = "A"
#   ttl     = 1
#   records = [aws_instance.conditions[count.index].private_ip]
# }

resource "aws_key_pair" "terraform_key" {
  key_name   = "tf-pub" # Choose a unique name for your key pair in AWS
  public_key = local.key_public
}

resource "aws_instance" "conditions" {
    count = 10
    ami = local.ami_id
    instance_type = local.instance_type # var.instance_names[count.index] == "MongoDB" || var.instance_names[count.index] == "MySQL" ? "t3.medium" : "t2.micro"
    key_name = aws_key_pair.terraform_key.key_name

    tags = {
        Name = var.instance_names[count.index]
    }
}