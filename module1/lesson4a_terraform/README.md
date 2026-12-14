# Lesson 4A — Terraform Homework

## Overview

This assignment demonstrates using Terraform to provision, manage, and destroy AWS infrastructure. I created an AWS VPC, configured remote state storage using an S3 backend, deployed a public and private network across three Availability Zones, reviewed Terraform plans, and verified successful cleanup.

## AWS Configuration

| Setting | Value |
|---|---|
| AWS Provider | hashicorp/aws |
| AWS Region | eu-west-1 (Europe/Ireland) |
| VPC Resource | aws_vpc.app1 |
| VPC Name | app1 |
| CIDR Block | 10.32.0.0/16 |
| Owner | Chewbacca |
| Service | application1 |
| Planet | Mustafar |

## Terraform Configuration Files

The `class5` directory contains:

- `0-Auth.tf` — AWS provider and Terraform configuration.
- `1-VPC.tf` — VPC resource definition.
- `2-Subnets.tf` — Three public and three private subnets.
- `3-IGW.tf` — Internet gateway configuration.
- `4-NAT.tf` — Elastic IP and NAT gateway configuration.
- `5-Route.tf` — Public and private route tables and associations.
- `A-backend.tf` — S3 remote state backend configuration.
- `outputs.tf` — VPC ID and CIDR outputs.
- `lesson4a_notes.md` — Assignment notes and lessons learned.

## Network Design

The VPC uses CIDR block `10.32.0.0/16`.

| Subnet | CIDR Block | Type |
|---|---|---|
| public_a | 10.32.1.0/24 | Public |
| public_b | 10.32.2.0/24 | Public |
| public_c | 10.32.3.0/24 | Public |
| private_a | 10.32.11.0/24 | Private |
| private_b | 10.32.12.0/24 | Private |
| private_c | 10.32.13.0/24 | Private |

The subnets are distributed across eu-west-1a, eu-west-1b, and eu-west-1c.

The internet gateway provides internet connectivity for public subnets. A NAT gateway allows resources in private subnets to access the internet for outbound connections.

## Remote State

Terraform state was migrated from local storage to an S3 backend.

- Bucket: `seir-tfstate-124118676173-michaelnyadimo`
- State key: `class5/terraform.tfstate`
- Region: `eu-west-1`
- Encryption: Enabled
- State locking: Enabled using the S3 lockfile feature

I verified the remote state object using the AWS CLI `head-object` command.

## Evidence Screenshots

Screenshots are stored in `class5/Screenshots/`.

| Screenshot | Description |
|---|---|
| `tf_apply.jpg` | Initial VPC deployment. |
| `tf_vpc_console.jpg` | VPC visible in the AWS Console. |
| `tf_bootstrap.jpg` | S3 backend bucket bootstrap. |
| `tf_migrate.jpg` | Migration to the S3 remote backend. |
| `tf_network_apply.jpg` | Successful deployment of the networking resources. |
| `tf_network_console.jpg` | Networking resources visible in AWS. |
| `tf_destroy.jpg` | Successful Terraform resource destruction. |

## Terraform Commands Used

```bash
terraform version
terraform init
terraform init -migrate-state
terraform fmt
terraform validate
terraform plan
terraform plan -out=network.tfplan
terraform show network.tfplan
terraform show -no-color network.tfplan > network-plan.txt
terraform apply
terraform apply network.tfplan
terraform state list
terraform state show aws_vpc.app1
terraform plan -destroy
terraform destroy
```

## Results and Cleanup

The initial VPC deployment completed successfully with one resource added.

The full networking deployment completed successfully with 17 additional resources added, for a total of 18 managed resources.

I reviewed the destruction plan before running `terraform destroy`. Terraform successfully destroyed all 18 managed resources, and the Terraform state list was empty afterward.

The S3 backend bucket and remote state object were preserved after cleanup.