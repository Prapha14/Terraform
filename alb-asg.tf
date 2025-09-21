# ALB
protocol = "HTTP"
default_action {
type = "forward"
target_group_arn = aws_lb_target_group.app_tg.arn
}


# IAM role for EC2 to talk to CloudWatch / SSM (optional)
resource "aws_iam_role" "ec2_role" {
name = "ec2-ssm-role"
assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json
}


data "aws_iam_policy_document" "ec2_assume_role" {
statement {
actions = ["sts:AssumeRole"]
principals {
type = "Service"
identifiers = ["ec2.amazonaws.com"]
}
}
}


resource "aws_iam_role_policy_attachment" "ssm_attach" {
role = aws_iam_role.ec2_role.name
policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}


resource "aws_iam_instance_profile" "ec2_profile" {
name = "ec2-profile"
role = aws_iam_role.ec2_role.name
}


# Launch Template
resource "aws_launch_template" "app_lt" {
name_prefix = "app-lt-"
image_id = data.aws_ami.amazon_linux.id
instance_type = var.app_instance_type
iam_instance_profile { name = aws_iam_instance_profile.ec2_profile.name }
user_data = base64encode(data.template_file.userdata.rendered)
tag_specifications {
resource_type = "instance"
tags = { Name = "app-server" }
}
}


data "aws_ami" "amazon_linux" {
most_recent = true
owners = ["amazon"]
filter {
name = "name"
values = ["amzn2-ami-hvm-*-x86_64-gp2"]
}
}


# AutoScaling Group
resource "aws_autoscaling_group" "app_asg" {
name = "app-asg"
min_size = var.app_desired_capacity
max_size = 3
desired_capacity = var.app_desired_capacity
launch_template {
id = aws_launch_template.app_lt.id
version = "$Latest"
}
vpc_zone_identifier = values(aws_subnet.private_app).* .id
target_group_arns = [aws_lb_target_group.app_tg.arn]
health_check_type = "ELB"
force_delete = true
tag {
key = "Name"
value = "app-asg-instance"
propagate_at_launch = true
}
}