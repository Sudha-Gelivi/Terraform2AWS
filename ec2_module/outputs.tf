output "Public_IP" {
    value = aws_instance.test[*].public_ip
}

output "instance_type" {
    value = aws_instance.test[*].instance_type
  
}
