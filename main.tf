resource "aws_instance" "worker" {
  ami           = "ami-0123456789abcdef0"
  instance_type = "t3.micro"
  metadata_options {
    http_tokens = "required"
  }
}

resource "aws_ebs_volume" "cache" {
  availability_zone = "us-east-1a"
  size              = 50
  type              = "gp3"
}
