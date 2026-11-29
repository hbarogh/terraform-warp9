provider "aws" {
  region = "us-east-2"
}

// Need 2 ec2 instances 

/*
- 2 ec2 instances 
- web server instance needs a fixed ip 
- need a security group for the web server that allows for ports 80 and 443

*/

variable "ingressrules" {
  type = list(number)
  default = [ 80, 443 ]
}

variable "egressrules" {
  type = list(number)
  default = [ 80, 443 ]
}

resource "aws_instance" "dbserver" {
  ami = "ami-01e4a7224fcbfe81f"
  instance_type = "t3.micro"
}

resource "aws_instance" "webServer" {
  ami = "ami-01e4a7224fcbfe81f"
  instance_type = "t3.micro"
  security_groups = [aws_security_group.webtraffic.name]
  user_data = file("${path.module}/server-script.sh")
}

resource "aws_eip" "elasticip" {
  instance = aws_instance.webServer.id
}

output "dbserverprivateip" {
  value = aws_instance.dbserver.private_ip
}

resource "aws_security_group" "webtraffic" {
  name = "Allow HTTPS"

  dynamic "ingress" {
    iterator = port
    for_each = var.ingressrules
    content {
    from_port = port.value
    to_port = port.value
    protocol = "TCP"
    cidr_blocks = ["0.0.0.0/0"]      
    }
  }

  dynamic "egress" {
    iterator = port 
    for_each = var.egressrules
    content {
    from_port = port.value
    to_port = port.value
    protocol = "TCP"
    cidr_blocks = ["0.0.0.0/0"]
    }
  }
}
