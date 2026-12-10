\# Lesson 4A — Terraform Notes



\## What Terraform Did



Terraform is an Infrastructure as Code (IaC) tool that allows me to create and manage cloud infrastructure using configuration files.



I used `0-Auth.tf` to configure the AWS provider and select the Europe (Ireland) region (`eu-west-1`).



I used `1-VPC.tf` to define an AWS VPC resource named `aws\_vpc.app1`.



The VPC was configured with the CIDR block `10.32.0.0/16` and tags identifying its name, service, owner, and planet.



The `terraform init` command initialized the working directory and downloaded the required AWS provider.



The `terraform plan` command allowed me to review the proposed infrastructure changes before applying them.



The `terraform apply` command checked the configuration against the existing infrastructure. Terraform reported that no changes were needed.



Terraform stores its local state information in the `terraform.tfstate` file in the working directory. This state tracks the resources Terraform manages.



\## Mistakes I Made



\- I initially questioned whether the AWS region should be US East or US West. The instructor's required region was Europe (Ireland), `eu-west-1`.

\- I learned that Terraform can report no changes when the configuration and existing infrastructure already match.

\- I learned to review the Terraform plan before applying changes.



\## Commands I Now Know by Heart



```bash

whoami

date

terraform version

terraform init

terraform fmt

terraform validate

terraform plan

terraform apply

terraform state list

terraform state show aws\_vpc.app1

```





