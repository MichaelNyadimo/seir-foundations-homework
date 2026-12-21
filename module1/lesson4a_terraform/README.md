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
## 21-Run Terraform Validation

| Run | VPC CIDR | Planned changes | Resource map | Plan file |
|---|---|---|---|---|
| run01 |  | Plan: 13 to add, 0 to change, 0 to destroy. | run01_resource_map.jpg | tfplan-1797561783.txt |
| run02 | 10.2.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run02_resource_map.jpg | tfplan-1797562477.txt |
| run03 | 10.3.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run03_resource_map.jpg | tfplan-1797563276.txt |
| run04 | 10.4.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run04_resource_map.jpg | tfplan-1797564266.txt |
| run05 | 10.5.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run05_resource_map.jpg | tfplan-1797564761.txt |
| run06 | 10.6.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run06_resource_map.jpg | tfplan-1797565366.txt |
| run07 | 10.7.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run07_resource_map.jpg | tfplan-1797566101.txt |
| run08 | 10.8.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run08_resource_map.jpg | tfplan-1797651547.txt |
| run09 | 10.9.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run09_resource_map.jpg | tfplan-1797651997.txt |
| run10 | 10.10.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run10_resource_map.jpg | tfplan-1797652378.txt |
| run11 | 10.11.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run11_resource_map.jpg | tfplan-1797653128.txt |
| run12 | 10.12.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run12_resource_map.jpg | tfplan-1797653881.txt |
| run13 | 10.13.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run13_resource_map.jpg | tfplan-1797654248.txt |
| run14 | 10.14.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run14_resource_map.jpg | tfplan-1797654690.txt |
| run15 | 10.15.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run15_resource_map.jpg | tfplan-1797738249.txt |
| run16 | 10.16.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run16_resource_map.jpg | tfplan-1797738706.txt |
| run17 | 10.17.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run17_resource_map.jpg | tfplan-1797739259.txt |
| run18 | 10.18.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run18_resource_map.jpg | tfplan-1797739676.txt |
| run19 | 10.19.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run19_resource_map.jpg | tfplan-1797740238.txt |
| run20 | 10.20.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run20_resource_map.jpg | tfplan-1797740537.txt |
| run21 | 10.21.0.0/16 | Plan: 18 to add, 0 to change, 0 to destroy. | run21_resource_map.jpg | tfplan-1797740950.txt |

## 21-Run Validation Results

All 21 Terraform validation runs were completed.

| Validation item | Result |
|---|---|
| Total runs | 21 completed |
| VPC CIDR sequence | 10.1.0.0/16 through 10.21.0.0/16 |
| Resources planned per run | 18 to add |
| Changes per run | 0 |
| Destructions in each creation plan | 0 |
| Resource maps | Saved for all 21 runs |
| Timestamped plan files | Saved for all 21 runs |
| Infrastructure cleanup | Completed after each run |

Each run is documented under its corresponding directory in `runs/`.

Each run directory contains:
- A `runNN_resource_map.jpg` resource map.
- A timestamped `tfplan-<timestamp>.txt` plan record.

The detailed run-by-run CIDR values, plan results, and artifact filenames are listed in the 21-Run Terraform Validation table above.

## Final Cleanup and Repository Hygiene

The networking deployment was destroyed successfully. The Terraform state list was empty after cleanup. The S3 backend bucket and remote state object were preserved.

Terraform-generated state files, `.terraform` directories, variable files, and saved plan binaries should remain excluded from Git. The submitted evidence consists of documentation, resource maps, and text plan records.

