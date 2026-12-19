resource "aws_instance" "ec2" {
    ami = "ami-0d95ab50794462f60"
    instance_type = "t3.micro"
    key_name = "key1"
    vpc_security_group_ids = ["sg-097fc27c766d0e59f"]

    tags = {
      Name = "server1"
    }
}

resource "aws_s3_bucket" "s3" {
    bucket = "rohitcloud.space"
    tags = {
      Name = "rohitcloud.space"
    }
}