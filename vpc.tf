resource "aws_vpc" "this" {
    cidr_block = "10.0.0.0/16"
    enable_dns_support   = true
    enable_dns_hostnames = true
    
    tags = {
        Name = "mern-devops-vpc"
    }
}

resource "aws_subnet" "public" {
  vpc_id = aws_vpc.this.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone = var.region
  tags = {
    Name = "mern-devops-public-subnet"
  }
}