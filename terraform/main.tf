provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "infra_sg" {
  name        = "cloud-infra-sg"
  description = "Allow Web, SSH, Prometheus, and Grafana traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Grafana
  }
  ingress {
    from_port   = 9090
    to_port     = 9090
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Prometheus
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web_server" {
  ami             = "ami-0c7217cdde317cfec" # Ubuntu 22.04 LTS
  instance_type   = "t2.micro"
  security_groups = [aws_security_group.infra_sg.name]
  user_data       = file("userdata.sh")

  tags = {
    Name = "Cloud-Infra-Project-Server"
  }
}

output "instance_public_ip" {
  value = aws_instance.web_server.public_ip
}
