variable "ami_id" {
  description = "AMI ID of joindevops RHEL9"
  type        = string
  default     = "ami-0220d79f3f480ecf5"
}

variable "instance_type" {
    default = "t3.micro"
}

variable "ec2_tags"{
    type = map (string)
    default = {
        name = "Roboshop"
        purpose = "variable-demo"
    }
}
variable "sg_name"{
    default = "allow-all-1"

}
variable "sg_description" {
    default = "allowin all ports from internet" 
}
variable "from_port"{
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
        Name = "allow-all-traffic"
    }
}

# variable "instance_type" {
#     default = "t3.micro"
# } 

variable "instances" {
    default = ["mongodb", "redis", "mysql" ,"rabbitmq"] #-->this is list count uses list 

} 

variable "zone_id" {
    default = "Z05169793PXSJ01X7N5ZV"
}

variable "domain_name" {
     default = "kodari.online"
}