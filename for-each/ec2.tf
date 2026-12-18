
# when we using set in for each we dont have to define each and value 

# resource "aws_instance" "vms" {
# for_each = toset(var.instances)
# ami           = var.ami_id 
# instance_type = var.instance_type


#   tags = {
#     Name        = each.key
#   }
# }



# # 4. Output the created instance IDs and Public IPs

# output "instance_details" {
#   value = {
#     for key, instance in aws_instance.managed_vms : key => {
#       id        = instance.id
#       public_ip = instance.public_ip
#     }
#   }
# }


# when we using map we have to define each and value 

resource "aws_instance" "vms" {
  for_each = tomap(var.instances)

  ami           = var.ami_id
#   instance_type = each.value.instance_type
  instance_type = each.value

  tags = {
    Name        = each.key
    # Environment = each.value.environment
    Environment  = each.key
  }
}

