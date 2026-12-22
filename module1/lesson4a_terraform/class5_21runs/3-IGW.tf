resource "aws_internet_gateway" "app1" {
  vpc_id = aws_vpc.run01.id

  tags = {
    Name = "app1-igw"
  }
}
