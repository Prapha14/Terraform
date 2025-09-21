# ALB Security Group
resource "aws_security_group" "alb_sg" {
name = "alb-sg"
vpc_id = aws_vpc.this.id
description = "Allow HTTP/HTTPS from internet"


ingress {
description = "HTTP"
from_port = 80
to_port = 80
protocol = "tcp"
cidr_blocks = ["0.0.0.0/0"]
}
ingress {
description = "HTTPS"
from_port = 443
to_port = 443
protocol = "tcp"
cidr_blocks = ["0.0.0.0/0"]
}
egress {
from_port = 0
to_port = 0
protocol = "-1"
cidr_blocks = ["0.0.0.0/0"]
}
tags = { Name = "alb-sg" }
}


# App SG - only allow from ALB
resource "aws_security_group" "app_sg" {
name = "app-sg"
vpc_id = aws_vpc.this.id
description = "Allow traffic from ALB only"


ingress {
from_port = 80
to_port = 80
protocol = "tcp"
security_groups = [aws_security_group.alb_sg.id]
description = "From ALB"
}


egress {
from_port = 0
to_port = 0
protocol = "-1"
cidr_blocks = ["0.0.0.0/0"]
}
tags = { Name = "app-sg" }
}


# DB SG - only allow from App SG
resource "aws_security_group" "db_sg" {
name = "db-sg"
vpc_id = aws_vpc.this.id
description = "Allow DB access from app servers only"


ingress {
from_port = 3306
to_port = 3306
protocol = "tcp"
security_groups = [aws_security_group.app_sg.id]
description = "MySQL from app"
}


egress {
from_port = 0
to_port = 0
protocol = "-1"
cidr_blocks = ["0.0.0.0/0"]
}
tags = { Name = "db-sg" }
}


# Bastion SG - allow SSH from your IP
resource "aws_security_group" "bastion_sg" {
name = "bastion-sg"
vpc_id = aws_vpc.this.id
description = "Bastion for SSH access"


ingress {
from_port = 22
to_port = 22
protocol = "tcp"
cidr_blocks = [var.allowed_ssh_cidr]
}
egress {
from_port = 0
to_port = 0
protocol = "-1"
cidr_blocks = ["0.0.0.0/0"]
}
tags = { Name = "bastion-sg" }
}