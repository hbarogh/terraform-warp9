resource "aws_instance" "dbserver" {
  ami = "ami-01e4a7224fcbfe81f"
  instance_type = "t3.micro"
}

output "dbserverprivateip" {
  value = aws_instance.dbserver.private_ip
}