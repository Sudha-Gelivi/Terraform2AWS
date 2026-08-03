###ec2 instance block###

resource "aws_instance" "test" {
  count = 5
  ami = var.ami_id
  instance_type = var.instance_type

  tags = {
   Name = "test-${count.index + 1}"

  }
}
