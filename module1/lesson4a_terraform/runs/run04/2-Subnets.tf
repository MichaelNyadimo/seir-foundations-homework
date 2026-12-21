resource "aws_subnet" "public_a" {
  vpc_id            = aws_vpc.app1.id
  cidr_block        = "10.4.1.0/24"
  availability_zone = "eu-west-1a"

  tags = {
    Name = "public-a"
  }
}

resource "aws_subnet" "private_a" {
  vpc_id            = aws_vpc.app1.id
  cidr_block        = "10.4.11.0/24"
  availability_zone = "eu-west-1a"

  tags = {
    Name = "private-a"
  }
}

resource "aws_subnet" "public_b" {
  vpc_id            = aws_vpc.app1.id
  cidr_block        = "10.4.2.0/24"
  availability_zone = "eu-west-1b"

  tags = {
    Name = "public-b"
  }
}

resource "aws_subnet" "private_b" {
  vpc_id            = aws_vpc.app1.id
  cidr_block        = "10.4.12.0/24"
  availability_zone = "eu-west-1b"

  tags = {
    Name = "private-b"
  }
}

resource "aws_subnet" "public_c" {
  vpc_id            = aws_vpc.app1.id
  cidr_block        = "10.4.3.0/24"
  availability_zone = "eu-west-1c"

  tags = {
    Name = "public-c"
  }
}

resource "aws_subnet" "private_c" {
  vpc_id            = aws_vpc.app1.id
  cidr_block        = "10.4.13.0/24"
  availability_zone = "eu-west-1c"

  tags = {
    Name = "private-c"
  }
}
