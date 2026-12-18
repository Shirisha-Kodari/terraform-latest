resource "aws_instance" "roboshop" {
#  for_each = var.instances #tomap 
  for_each = toset(var.instances)  # this uses the list list->toset 
  #  for_each   = tomap(var.instances) #created instances like mongodb,redis,mysql and this uses the map->tomap
  ami           = var.ami_id
  instance_type = "t3.micro" 
  # instance_type = each.value #like t3.micro,t3.small  when using toset it can not do each.key 
  vpc_security_group_ids = [ aws_security_group.allow_all.id]
   user_data = templatefile("${path.module}/userdata.sh", {
    instance_name = each.key
  })

  tags = {
    Name = each.key #like mongodb,redis 
  }
  
  }


resource "aws_security_group" "allow_all" {  
    name        = var.sg_name
    description = var.sg_description

  ingress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }
  egress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

   tags = var.sg_tags  
  }

# List → toset() → each.key is the instance name. Use a fixed instance_type.
# Map → for_each = var.instances → each.key is the name and each.value is the