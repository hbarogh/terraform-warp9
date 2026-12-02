provider "aws" {
  region = "us-east-2"
}

resource "aws_instance" "db" {
  ami = "ami-01e4a7224fcbfe81f"
  instance_type = "t3.micro"
}

resource "aws_instance" "ec2" {
  ami = "ami-01e4a7224fcbfe81f"
  instance_type = "t3.micro"
  depends_on = [ aws_instance.db ]
}