variable "ami" {
    default = "ami-0d95ab50794462f60" 
}

variable "key_name" {
  default = "key1"
}

variable "instance_type" {
  default = "t3.micro"
}

# variable "sg" {
#   default = "sg-097fc27c766d0e59f"
# }

variable "volume_size" {
  default = 8
}

variable "volume_type" {
  default = "gp3"
}


variable "ec2_tags" {
    type = map(string)

    default = {
      Name = "server1"
    }
  
}