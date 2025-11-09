data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_security_group" "allow_http" {
  filter {
    name   = "group-name"
    values = ["secg-allow-http-all-ips"]
  }
}


resource "aws_instance" "default" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = element(data.aws_subnets.default.ids, 0)
  vpc_security_group_ids = [data.aws_security_group.allow_http.id]
  user_data              = <<EOF
              #!/bin/bash
              echo "Hello, World!" > index.html
              nohup python -m http.server 8080 &
              EOF
}
