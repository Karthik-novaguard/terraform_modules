resource "aws_vpc" "myvpc" {
  cidr_block = var.vpc_cidr

  tags = {
    name = "Myvpc"
  }
}

resource "aws_subnet" "private" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = var.private_subnet_cidr
  availability_zone       = var.az
  map_public_ip_on_launch = true

  tags = {
    name = "Private_subnet-for-${aws_vpc.myvpc.tags["name"]}"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.az
  map_public_ip_on_launch = true

  tags = {
    name = "Public_subnet-for-${aws_vpc.myvpc.tags["name"]}"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.myvpc.id

  tags = {
    name = "igw-for-${aws_vpc.myvpc.tags["name"]}"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.myvpc.id

  tags = {
    name = "public-route-table-for-${aws_vpc.myvpc.tags["name"]}"
  }
}


resource "aws_route" "public_route" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public_rt.id
}