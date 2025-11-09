variable "ami" {
  type        = string
  description = "The ami of the ec2 instance"
  default     = "ami-0a854fe96e0b45e4e"
}

variable "instance_type" {
  type        = string
  description = "The type of the instance to deploy"
  default     = "t2.micro"
}
