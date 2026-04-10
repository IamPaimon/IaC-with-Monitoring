#############################################
# Provider Configuration
#############################################
provider "aws" {
  region = var.region
}

#############################################
# Get Latest Ubuntu AMI (Dynamic - No Errors)
#############################################
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

#############################################
# Security Group (Allow SSH + HTTP)
#############################################
resource "aws_security_group" "web_sg" {
  name        = "terraform-web-sg"
  description = "Allow SSH and HTTP access"

  ingress {
    description = "SSH Access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP Access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "terraform-web-sg"
  }
}

#############################################
# EC2 Instance (Ubuntu + t3.small)
#############################################
resource "aws_instance" "web_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  security_groups = [aws_security_group.web_sg.name]

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install apache2 -y
              systemctl start apache2
              systemctl enable apache2
              echo "<h1>Terraform Ubuntu Server</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = "Terraform-Ubuntu-Server"
  }
}

#############################################
# CloudWatch Alarm (CPU Monitoring)
#############################################
resource "aws_cloudwatch_metric_alarm" "cpu_alarm" {
  alarm_name          = "terraform-ec2-high-cpu"
  alarm_description   = "Triggers when CPU exceeds 70%"

  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  threshold           = 70

  metric_name = "CPUUtilization"
  namespace   = "AWS/EC2"
  period      = 60
  statistic   = "Average"

  dimensions = {
    InstanceId = aws_instance.web_server.id
  }

  treat_missing_data = "notBreaching"
}

#############################################
# Output Public IP
#############################################
output "ec2_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.web_server.public_ip
}
