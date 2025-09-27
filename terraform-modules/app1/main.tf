
locals {

    common_tags ={
        owner = "Amol"
        environment = "Test"
        financial_owner = "XYZ-ABC"
        department = "IT"
        project = "Terraform"
    }
}

resource "aws_instance" "web1" {
  ami           = "ami-02d26659fd82cf299"
  instance_type = var.instance_type
  key_name      = "demo-key-pair-12th-apr"
  availability_zone = "ap-south-1b"

  tags = merge(
    local.common_tags,
    {
      Name = "Web-Server-1"
    }
  )
}
