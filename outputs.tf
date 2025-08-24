output "public_ip" {
  value = aws_lightsail_instance.dev.public_ip_address
}

output "username" {
  value = aws_lightsail_instance.dev.username
}

output "availability_zone" {
  value = aws_lightsail_instance.dev.availability_zone
}