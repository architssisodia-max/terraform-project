variable "aws_instance_type" {

    default = "t3.micro"
    type = string
  
}
variable "root_aws_storage_size" {
    default = 15
    type = number
  
}

variable "ec2_ami_id" {

    default = "ami-0f5fcdfbd140e4ab7"
    type = string
  
}

variable "env" {

    default = "dev"
    type = string
  
}

variable "default_root_disk_size" {

    default = 10
    type = number
  
}