# lp_tf_s3table

Terraform project to create an S3 bucket and a marker object for a namespaced table.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads)
- AWS credentials with permissions to create S3 buckets and objects

## Install Terraform

1. Download Terraform for your OS from:
   https://developer.hashicorp.com/terraform/downloads
2. Unzip and place the binary in your `PATH`
3. Verify installation:

```sh

git config --global user.name "Your Name"
git config --global user.email "youremail@example.com"

export AWS_ACCESS_KEY_ID="XXXXXXXXXXXXXXXX"
export AWS_SECRET_ACCESS_KEY="xxxxxxxxxxxxxxxx"
export AWS_SESSION_TOKEN="xxxxxxxxx"
terraform --version

cd terraform
terraform init
terraform plan -var-file="env.tfvars"
terraform apply -var-file="env.tfvars"

