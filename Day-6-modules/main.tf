module "vpc" {
    source = "./module/vpc"
    vpc_cidr = "10.0.0.0/16"
    public_cidr = "10.0.0.0/22"
    private_cidr = "10.0.4.0/22"
    public_az = "ap-south-1a"
    private_az = "ap-south-1b"
    sg_name = "my_security_group"
    http_port = 80
  
}

module "ec2" {
    source = "./module/ec2"
    ami = "ami-0d95ab50794462f60"
    instance_type = "t3.micro"
    key_name = "key1"
    public_subnet = module.vpc.public_subnet_id
    private_subnet = module.vpc.private_subnet_id
    sg_id = module.vpc.sg_id

}