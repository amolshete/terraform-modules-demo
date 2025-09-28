variable "instance_type" {
  description = "Type of EC2 instance"
  type        = string
  default = "t2.micro"
}

variable "profile" {
  description = "AWS CLI Profile to use"
  type        = string
}

# variable "instance_count" {
#   description = "Number of EC2 instances to launch"
#   type        = number
#   validation {
#     condition     = var.instance_count > 0
#     error_message = "Instance count must be greater than zero."
#   }
  
# }

