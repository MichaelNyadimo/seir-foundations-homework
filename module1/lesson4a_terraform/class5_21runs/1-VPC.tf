resource "aws_vpc" "run01" {
  cidr_block = "10.1.0.0/16"

  tags = {
    Name    = "run01"
    Service = "application1"
    Owner   = "Chewbacca"
    Planet  = "Mustafar"
  }
}
