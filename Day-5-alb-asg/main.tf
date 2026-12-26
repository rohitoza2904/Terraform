data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "sg" {
  name = "my_sg"
  description = "my_sg"
  vpc_id = data.aws_vpc.default.id

  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "my_sg"
  }
  
}

resource "aws_lb_target_group" "tg" {
  name = "tg"
  port = 80
  vpc_id = data.aws_vpc.default.id
  protocol = "HTTP"
  health_check {
    path = "/"
  }
  
}

resource "aws_lb" "alb" {
  name = "alb"
  load_balancer_type = "application"
  internal = false
  security_groups = [aws_security_group.sg.id]
  subnets = [
    "subnet-0e7a4c4dfa6eeec90",
    "subnet-03927bbf06b6534d3"
  ]

  tags = {
    Name = "alb"
  }
}



resource "aws_lb_listener" "lb_listener" {
  port = 80
  protocol = "HTTP"
  load_balancer_arn = aws_lb.alb.arn
  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
  
}

resource "aws_launch_template" "lt" {
  name_prefix = "webtemplate"
  image_id = "ami-0d95ab50794462f60"
  key_name = "key1"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.sg.id]
  user_data = filebase64("/root/Terraform/Day-5-alb-asg/user_data.sh")
  
}

resource "aws_autoscaling_group" "asg" {
  name = "asg"
  desired_capacity = 2
  min_size = 1
  max_size = 5
  target_group_arns = [aws_lb_target_group.tg.arn]
  health_check_type = "ELB"
  vpc_zone_identifier = [
    "subnet-03927bbf06b6534d3",
    "subnet-0e7a4c4dfa6eeec90"
  ]

  launch_template {
    id = aws_launch_template.lt.id
    version = "$Latest"
  }
  
}
