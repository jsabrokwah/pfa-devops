data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_iam_role" "management" {
  name = "${var.name_prefix}-management-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = var.tags
}

resource "aws_iam_role_policy" "management" {
  name = "${var.name_prefix}-management-policy"
  role = aws_iam_role.management.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "cloudwatch:GetMetricStatistics",
          "cloudwatch:ListMetrics",
          "cloudwatch:PutMetricData",
          "ec2:DescribeVolumes",
          "ec2:DescribeTags",
          "logs:PutLogEvents",
          "logs:CreateLogGroup",
          "logs:CreateLogStream"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_instance_profile" "management" {
  name = "${var.name_prefix}-management-profile"
  role = aws_iam_role.management.name

  tags = var.tags
}

resource "aws_instance" "management" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  key_name              = var.key_name
  vpc_security_group_ids = [var.management_security_group_id]
  subnet_id             = var.private_subnet_id
  iam_instance_profile  = aws_iam_instance_profile.management.name

  user_data = base64encode(templatefile("${path.module}/user_data.sh", {
    name_prefix = var.name_prefix
  }))

  root_block_device {
    volume_type = "gp3"
    volume_size = 20
    encrypted   = true
  }

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-management"
  })
}

resource "aws_eip" "management" {
  instance = aws_instance.management.id
  domain   = "vpc"

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-management-eip"
  })
}