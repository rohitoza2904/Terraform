resource "aws_instance" "ec2" {
    ami = "ami-0d95ab50794462f60"
    key_name = "key1"
    instance_type = "t3.micro"
    tags = {
      Name = "instance"
    }
  
}