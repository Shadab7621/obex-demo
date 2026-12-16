resource "aws_instance" "worker" {
  ami           = "ami-0123456789abcdef0"
  instance_type = "t3.micro"
  metadata_options {
    http_tokens = "required"
  }
  tags = {
    owner = "platform"
    env   = "prod"
  }
}

resource "aws_ebs_volume" "cache" {
  availability_zone = "ap-south-1a"
  size              = 50
  type              = "gp3"
  encrypted         = true
  tags = {
    owner = "platform"
    env   = "prod"
  }
}
