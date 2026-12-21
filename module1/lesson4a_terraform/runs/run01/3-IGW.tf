resource "aws_internet_gateway" "app1" {
  vpc_id = aws_vpc.app1.id

  tags = {
    Name = "app1-igw"
  }
}
