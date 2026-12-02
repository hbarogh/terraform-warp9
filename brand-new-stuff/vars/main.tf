provider "aws" {
  region = "us-east-2"
}

variable "number_of_servers" {
  type = number
}

resource "aws_instance" "ec2" {
  ami = "ami-01e4a7224fcbfe81f"
  instance_type = "t3.micro"
  count = var.number_of_servers
}


