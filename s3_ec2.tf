resource "aws_s3_bucket" "my_bucket" {
  bucket = "terraform-in-one-shot-archit"
}

resource "aws_key_pair" "deployer" {
  key_name   = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")

}

resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_security" {

  name        = "automate_sg"
  description = "this will add automated security"
  vpc_id      = aws_default_vpc.default.id

  ingress {

    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "ssh is open"


  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "http open"
  }
  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "flask app"
  }
  egress {

    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all access"

  }


}

resource "aws_instance" "my_instance" {
  for_each = tomap({
    my_fist_ec2_terraform_t3_micro = "t3.micro"
    my_fist_ec2_terraform_t3_small = "t3.small"

  })
  key_name        = aws_key_pair.deployer.key_name
  security_groups = [aws_security_group.my_security.name]
  instance_type   = each.value
  ami             = var.ec2_ami_id
  user_data       = file("install_nginx.sh")
  root_block_device {
    #volume_size = var.root_aws_storage_size

    volume_size = var.env == "prod" ? 20 : var.default_root_disk_size

    volume_type = "gp3"
  }
  tags = {
    Name = each.key
  }
}

