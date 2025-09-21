# 3-tier VPC Terraform Project


Steps to run:
1. Copy the files into a folder.
2. Save userdata.tpl as-is and reference path is already used by template file data (the template is embedded in the TF code). If you change location, adjust the `data.template_file.userdata` call.
3. Copy `terraform.tfvars.example` to `terraform.tfvars` and set `db_password` and `allowed_ssh_cidr` to your IP.
4. `terraform init`
5. `terraform plan` # inspect
6. `terraform apply` # approves and deploys


**Important:** This will create resources that may incur AWS charges. Destroy when done: `terraform destroy`.
