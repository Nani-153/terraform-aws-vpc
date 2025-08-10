data "aws_availability_zones" "available" {
  state = "available"
}
                                           # these data source code info taken from "Terraform Registry" AWS Documentation in internet   

data "aws_vpc" "default" {
  default = true
}

data "aws_route_table" "main"{
  vpc_id = data.aws_vpc.default.id               
  filter {                                   # filter is used here bcz there is a possibility of multiple route tables 
    name = "association.main"
    values = ["true"]
  }
}