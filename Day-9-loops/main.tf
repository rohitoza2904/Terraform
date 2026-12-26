resource "aws_instance" "ec2" {
    for_each = tomap({
        server-1 = "t3.micro"
        server-2 = "t3.small"
        server-3 = "c7i-flex.large"
    })
    ami = "ami-0d95ab50794462f60"
    instance_type = each.value
    key_name = "key1"
    # count = 3
    tags = {
      Name = each.key
    }
}