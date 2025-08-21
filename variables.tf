#Create aws vpc
variable "VPC_cidr" {
  description = "cidr block of AWS VPC"
}
variable "VPC_tenancy" {
  description = "vpc instance tenancy"
}
variable "VPC_Name" {
  description = "Name of VPC"
}

# create aws public subnet
variable "PublicSubnet_cidr" {
  description = "cidr block of public subnet"
}
variable "PublicSubnet_AvailZone" {
  description = "Availability zone for public subnet"
}
variable "PublicSubnet_Name" {
  description = "Public subnet name"
}

# create aws private subnet
variable "PrivateSubnet_cidr" {
  description = "cidr block of Private subnet"
}
variable "PrivateSubnet_AvailZone" {
  description = "Availability zone for private subnet"
}
variable "PrivateSubnet_Name" {
  description = "Private subnet name"
}

# create internet gateway
variable "internet_gateway" {
  description = "Internet Gateway Name"
}

# create a public route table
variable "Public_RT_cidr" {
  description = "cidr of Public route table"
}
variable "Public_RT_Name" {
  description = "Name of Public route table"
}

# create a private route table
variable "Private_RT_cidr" {
  description = "cidr of private route table"
}
variable "Private_RT_Name" {
  description = "Name of Private route table"
}

# Create elastic ip address
variable "EIP_Domain" {
  description = "EIP domain"
}
variable "EIP_Name" {
  description = "elastic ip address"
}

# Create NAT gateway
variable "NAT_Gateway_Name" {
  description = "Name of NAT gateway"
}

# create instance in public subnet
variable "public_instance_ami" {
  description = "AMI of instance created in Public Subnet"
}
variable "public_instance_type" {
  description = "instance type in Public subnet"
}
variable "public_instance_key" {
  description = "Instance key in public subnet"
}
variable "public_instance_name" {
  description = "Instance name in Public subnet"
}

# create instance in private subnet
variable "private_instance_ami" {
  description = "AMI of instance created in Private Subnet"
}
variable "private_instance_type" {
  description = "instance type in Private subnet"
}
variable "private_instance_key" {
  description = "Instance key in private subnet"
}
variable "private_instance_name" {
  description = "Instance name in Private subnet"
}

