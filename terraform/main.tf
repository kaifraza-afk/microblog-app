provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_security_group" "web_sg" {
  name        = "microblog-sg"
  description = "Allow HTTP and SSH traffic"

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "microblog_ec2" {
  ami           = "ami-0c94855ba95c71c99" # Ubuntu 22.04 LTS
  instance_type = "t2.micro"
  key_name      = "your-keypair-name"
  security_groups = [aws_security_group.web_sg.name]

  user_data = <<-EOF
              #!/bin/bash
              sudo apt update -y
              sudo apt install -y docker.io
              sudo systemctl start docker
              sudo systemctl enable docker
              EOF

  tags = {
    Name = "Microblog-Instance"
  }
}

output "public_ip" {
  value = aws_instance.microblog_ec2.public_ip
}