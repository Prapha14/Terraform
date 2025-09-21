resource "aws_db_subnet_group" "rds_subnets" {
name = "rds-subnet-group"
subnet_ids = values(aws_subnet.private_db).* .id
tags = { Name = "rds-subnet-group" }
}


resource "aws_db_instance" "default" {
identifier = "3tier-db"
allocated_storage = 20
engine = var.db_engine
engine_version = var.db_engine_version
instance_class = "db.t3.micro"
name = "appdb"
username = var.db_username
password = var.db_password
db_subnet_group_name = aws_db_subnet_group.rds_subnets.name
vpc_security_group_ids = [aws_security_group.db_sg.id]
multi_az = true
skip_final_snapshot = true
publicly_accessible = false
tags = { Name = "3tier-rds" }
}