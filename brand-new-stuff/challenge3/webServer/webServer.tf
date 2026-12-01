variable "securityGroup" {
  type = string
}

resource "aws_instance" "webServer" {
  ami = "ami-01e4a7224fcbfe81f"
  instance_type = "t3.micro"
  security_groups = [var.securityGroup]
  user_data = file("${path.module}/../userDataScripts/server-script.sh")
}