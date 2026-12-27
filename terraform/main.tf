resource "aws_vpc" "vpc_k8s" {
  tags = {
    Name = "DEV"
  }
  cidr_block = "10.0.0.0/16"
}


resource "aws_subnet" "subnet1_front" {
  vpc_id = aws_vpc.vpc_k8s.id
  cidr_block = "10.0.21.0/24"
  availability_zone = "eu-west-3a"

  tags = {
    Name = "dev_a_front"
  }
}

resource "aws_subnet" "subnet2_front" {
  vpc_id = aws_vpc.vpc_k8s.id
  cidr_block = "10.0.13.0/24"
  availability_zone = "eu-west-3b"

  tags = {
    Name = "dev_b_front"
  }
}

resource "aws_subnet" "subnet1_k8s" {
  vpc_id = aws_vpc.vpc_k8s.id
  cidr_block = "10.0.83.0/24"
  availability_zone = "eu-west-3a"

  tags = {
    Name = "dev_a_backend"
  }
}

resource "aws_subnet" "subnet2_k8s" {
  vpc_id = aws_vpc.vpc_k8s.id
  cidr_block = "10.0.57.0/24"
  availability_zone = "eu-west-3b"

  tags = {
    Name = "dev_b_backend"
  }
}

resource "aws_internet_gateway" "IGW" {
  vpc_id = aws_vpc.vpc_k8s.id

  tags = {
    Name = "main_igw"
  }
}

resource "aws_route_table" "rt_k8s_public" {
  vpc_id = aws_vpc.vpc_k8s.id

  tags = {
    Name = "public_rt"
  }
}

resource "aws_route" "public_route" {
  route_table_id = aws_route_table.rt_k8s_public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.IGW.id
}

resource "aws_route_table_association" "public" {
  for_each = {
    subnet_1 = aws_subnet.subnet1_front.id
    subnet_2 = aws_subnet.subnet2_front.id
  }

  subnet_id = each.value
  route_table_id = aws_route_table.rt_k8s_public.id
}

resource "aws_nat_gateway" "public_nt_gw" {

}
