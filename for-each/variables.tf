variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "ami_id" {
  description = "AMI ID for EC2"
  type        = string
  default     = "ami-0220d79f3f480ecf5"
}

# variable "instance_type"{
#     type = string 
#     default = "t3.micro"
# }

# variable "ec2_instances" {
#   description = "EC2 instances to create"

#   type = map(object({
#     instance_type = string
#     environment   = string
#   }))

#   default = {
#     web-server = {
#       instance_type = "t3.micro"
#       environment   = "production"
#     }

#     app-server = {
#       instance_type = "t3.small"
#       environment   = "staging"
#     }

#     db-server = {
#       instance_type = "t3.medium"
#       environment   = "development"
#     }
#   }
# }


# for each using this set to create resources 
# variable "instances" {
#   type = set(string)

#   default = [
#     "mongodb",
#     "redis",
#     "mysql",
#     "rabbitmq"
#   ]
# }

variable "instances" {
  type = map(string)

  default = {
    mongodb = "t3.micro"
    redis   = "t3.micro"
    mysql   = "t3.small"
    rabbitmq = "t3.small"
  }
}