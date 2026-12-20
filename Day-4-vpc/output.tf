output "aws_public_ip" {
  value = aws_instance.public_instance[*].public_ip
  
}