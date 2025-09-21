output "vpc_id" {
value = aws_vpc.this.id
}


output "alb_dns" {
value = aws_lb.alb.dns_name
}


output "rds_endpoint" {
value = aws_db_instance.default.endpoint
}