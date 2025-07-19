provider "aws" {
  region  = "eu-west-1"
  profile = "pfa-monitoring"
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnet" "default_subnet" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }

  filter {
    name   = "default-for-az"
    values = ["true"]
  }

  availability_zone = "eu-west-1a"
}

resource "aws_key_pair" "pfa_key" {
  key_name   = "pfa-management-key"
  public_key = file(var.public_key_path)
}

resource "aws_security_group" "pfa_backend_sg" {
  name        = "pfa-backend-sg"
  description = "Allow SSH and backend access"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP API on port 8080"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "pfa_backend" {
  ami                         = "ami-0f9ae750e8274075b"
  instance_type               = "t2.micro"
  subnet_id                   = data.aws_subnet.default_subnet.id
  associate_public_ip_address = true
  key_name                    = aws_key_pair.pfa_key.key_name
  vpc_security_group_ids      = [aws_security_group.pfa_backend_sg.id]

  user_data = file("${path.module}/user-data.sh")

  tags = {
    Name = "pfa-dev-backend"
  }
}
