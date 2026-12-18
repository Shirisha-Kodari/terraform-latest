# conditions: 

A Terraform conditional expression allows us to choose one value based on whether a condition is true or false.


# syntax: 
condition ? value_if_true : value_if_false

Terraform conditional expressions are used when I want to dynamically select a value based on a condition
# example: 

var.environment == "prod" ? "t3.micro" : "t3.small"

var.environment == "prod"
          ↓
      condition

"t3.micro"
    ↓
value if TRUE 

"t3.small"
    ↓
value if FALSE


Is var.environment equal to "prod"?
             |
        ┌────┴────┐
       YES       NO
        |         |
    t3.micro   t3.small

you define variables like this and this condtion of true then create prod=t3.micro 

you define variabled 

variable "environment" {
  default = "prod"
}

terraform evaluates:
"prod" == "prod" -->true 

Therefore Terraform chooses:
t3.micro

you define variables like this condition is false then create t3.small 

variable "environment" {
  default = "dev "
}

dev == prod -->false condition then create t3.small 

Therefore Terraform chooses:
t3.micro

| Environment | Condition             | Instance Type |
| ----------- | --------------------- | ------------- |
| `prod`      | `prod == prod` → TRUE | `t3.micro`    |
| `dev`       | `dev == prod` → FALSE | `t3.small`    |
