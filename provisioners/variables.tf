variable "ami_id" {
  description = "AMI ID of joindevops RHEL9"
  type        = string
  default     = "ami-0055977a6e828a4f4"
}

variable "instance_type" {
    default = "t3.micro"
}

variable "ec2_tags"{
    type = map (string)
    default = {
        Name = "helloworld"
        Purpose = "variable-demo"
    }
}
variable "sg_name"{
    default = "allow-all"

}
variable "sg_description" {
    default = "allowin all ports from internet" 
}
variable "from_port"{
    type = number
    default = 0
}
variable "to_port"{
    type = number
    default = 0
}
variable "cidr_blocks"{
    type = list(string)
    default = ["0.0.0.0/0"]

}

variable "sg_tags" {
    default = {
        Name = "allow-all-sg"
    }
  
}
    