variable "region" {
type = string
default = "ap-south-1"
}


variable "vpc_cidr" {
type = string
default = "10.0.0.0/16"
}


variable "public_subnets" {
type = list(string)
default = ["10.0.1.0/24", "10.0.2.0/24"]
}


variable "private_app_subnets" {
type = list(string)
default = ["10.0.3.0/24", "10.0.4.0/24"]
}


variable "private_db_subnets" {
type = list(string)
default = ["10.0.5.0/24", "10.0.6.0/24"]
}


variable "azs" {
type = list(string)
default = []
}


variable "allowed_ssh_cidr" {
type = string
default = "0.0.0.0/0" # CHANGE this to your IP for security
}


variable "app_instance_type" {
type = string
default = "t3.micro"
}


variable "app_desired_capacity" {
type = number
default = 1
}


variable "db_username" {
type = string
default = "admin"
}


variable "db_password" {
type = string
sensitive = true
}


variable "db_engine" {
type = string
default = "mysql"
}


variable "db_engine_version" {
type = string
default = "8.0"
}