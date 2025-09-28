
locals {
    env = "prod"
    region = "ap-south-1"
    common_tags ={
        owner = "Amol"
        environment = "Test"
        financial_owner = "XYZ-ABC"
        department = "IT"
        project = "Terraform"
    }
}

#to check on this
# check "prod_region" {
#     assert {
#         condition = !(local.region == "ap-south-1")
#         error_message = "Deployment to prod region is not allowed."
#     }
# }

# resource "aws_instance" "web" {
#   ami           = "ami-02d26659fd82cf299"
#   instance_type = var.instance_type
#   count = 3
#   key_name      = "demo-key-pair-12th-apr"
#   availability_zone = "ap-south-1b"

#   tags = merge(
#     local.common_tags,
#     {
#       Name = "Web-Server-1"
#     }
#   )
# }

# output "instance_ids" {
#   value = aws_instance.web[1].id
  
# }

# resource "aws_s3_bucket" "demo-bucket" {
#     count = 3
#     bucket = "demo-terraform-bucket-38438438-${count.index}"
  
# }

# variable "test-cases" {
#   default = ["case1", "case2", "case3", "case4"]
# }

# resource "aws_instance" "web" {
#     count = length(var.test-cases)
#     ami = "ami-02d26659fd82cf299"
#     instance_type = "t2.micro"
#     tags = {
#         Name = var.test-cases[count.index]
#     }
# }

# variable "servers" {
#     default = {
#         dev = "t2.micro"
#         stage = "t2.small"
#         prod = "t2.medium"
  
# }
# }

# resource "aws_instance" "dynamic-server" {
#   for_each = var.servers
#   instance_type = each.value
#   ami           = "ami-02d26659fd82cf299"

#   tags = {
#     Name = each.key
#   }

# }


variable "server_map" {
    default = {
        dev = {
            instance_type = "t2.micro"
            ami = "ami-02d26659fd82cf299" #ami is of ubuntu
        }
        stage = {
            instance_type = "t2.small"
            ami = "ami-01b6d88af12965bb6" #ami is of amazon linux
        }
        prod = {
            instance_type = "t2.medium"
            ami = "ami-0cf8ec67f4b13b491" #ami is of redhat
        }
    }
  
}

resource "aws_instance" "map-server" {
  for_each = var.server_map
  instance_type = each.value.instance_type
  ami           = each.value.ami

  tags = {
    Name = each.key
  }
  
}



variable "server_map_count" {
    default = [
        {
            name = "dev_count"
            instance_type = "t2.micro"
            ami = "ami-02d26659fd82cf299" #ami is of ubuntu
        },
        {
            name = "stage_count"
            instance_type = "t2.small"
            ami = "ami-01b6d88af12965bb6" #ami is of amazon linux
        },
        {    
            name = "prod_count"
            instance_type = "t2.medium"
            ami = "ami-0cf8ec67f4b13b491" #ami is of redhat
        }
    ]
    }

resource "aws_instance" "map-server-count" {
    count = length(var.server_map_count)
    instance_type = var.server_map_count[count.index].instance_type
    ami = var.server_map_count[count.index].ami
    tags = {
        Name = var.server_map_count[count.index].name
    }
}
  
