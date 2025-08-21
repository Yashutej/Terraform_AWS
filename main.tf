# Create aws vpc

resource "aws_vpc" "main" {
  cidr_block       = var.VPC_cidr
  instance_tenancy = var.VPC_tenancy

  tags = {
    Name = var.VPC_Name
  }
}

# create aws public subnet

resource "aws_subnet" "public" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.PublicSubnet_cidr
  availability_zone = var.PublicSubnet_AvailZone

  tags = {
    Name = var.PublicSubnet_Name
  }
}

# create aws private subnet

resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.PrivateSubnet_cidr
  availability_zone = var.PrivateSubnet_AvailZone

  tags = {
    Name = var.PrivateSubnet_Name
  }
}

# create internet gateway

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = var.internet_gateway
  }
}

# create a public route table

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = var.Public_RT_cidr
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = var.Public_RT_Name
  }
}

# associate route table

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# Create elastic ip address

resource "aws_eip" "lb" {
  domain = var.EIP_Domain

  tags = {
    Name = var.EIP_Name
  }
}

# Create NAT gateway

resource "aws_nat_gateway" "example" {
  subnet_id     = aws_subnet.public.id
  allocation_id = aws_eip.lb.id

  tags = {
    Name = var.NAT_Gateway_Name
  }
}

# create a private route table

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = var.Private_RT_cidr
    gateway_id = aws_nat_gateway.example.id
  }

  tags = {
    Name = var.Private_RT_Name
  }
}

# associate route table

resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private.id
}

# create instance in public subnet

resource "aws_instance" "public_instance" {
  ami                         = var.public_instance_ami # Replace with ur region ami id
  instance_type               = var.public_instance_type
  key_name                    = var.public_instance_key
  subnet_id                   = aws_subnet.public.id
  associate_public_ip_address = true


  tags = {
    Name = var.public_instance_name
  }
}

resource "aws_instance" "private_instance" {
  ami                         = var.private_instance_ami # Replace with ur region ami id
  instance_type               = var.private_instance_type
  key_name                    = var.private_instance_key
  subnet_id                   = aws_subnet.private.id
  associate_public_ip_address = false


  tags = {
    Name = var.private_instance_name
  }
}
