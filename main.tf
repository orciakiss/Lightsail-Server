resource "aws_lightsail_instance" "dev" {
  name              = var.instance_name
  availability_zone = var.availability_zone
  blueprint_id      = var.blueprint_id
  bundle_id         = var.bundle_id

  # Load userdata script from a file for cleaner structure
  user_data = file("${path.module}/userdata/apache_setup.sh")

  tags = {
    Name = var.instance_name
    Env  = "dev"
  }
}

# Open HTTP port 80 to the world
resource "aws_lightsail_instance_public_ports" "dev_http" {
  instance_name = aws_lightsail_instance.dev.name

  port_info {
    protocol  = "tcp"
    from_port = 80
    to_port   = 80
  }
}