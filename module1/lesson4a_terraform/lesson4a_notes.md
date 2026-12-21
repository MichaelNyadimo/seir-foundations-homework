# Lesson 4A – Terraform Notes and Lessons Learned

## Assignment Notes

- Used Terraform to define and manage AWS infrastructure.
- Used the AWS provider and configured the target region as eu-west-1.
- Created a VPC using CIDR block 10.32.0.0/16.
- Created three public and three private subnets across eu-west-1a, eu-west-1b, and eu-west-1c.
- Configured an internet gateway for public subnet connectivity.
- Configured an Elastic IP and NAT gateway for outbound connectivity from private subnets.
- Created public and private route tables and subnet associations.
- Configured an S3 backend for remote Terraform state.
- Migrated Terraform state from local storage to the S3 backend.
- Practiced the Terraform workflow: init, plan, apply, and destroy.
- Completed the required repeated Terraform runs and saved plan evidence.

## Lessons Learned

- Terraform configuration files can be separated by resource type to make infrastructure easier to manage.
- Resource references allow Terraform to connect dependent resources.
- Public and private subnets require different routing configurations.
- A NAT gateway allows private subnet resources to make outbound connections without making them directly reachable from the internet.
- Terraform plan should be reviewed before applying infrastructure changes.
- Remote state provides a centralized location for Terraform state.
- State migration should be verified before continuing with infrastructure changes.
- Terraform destroy should be reviewed carefully to avoid removing resources that need to be preserved.
- Generated state files and other sensitive Terraform artifacts should not be committed to Git.

## Cleanup

The networking deployment was destroyed successfully. The Terraform state list was empty after cleanup. The S3 backend bucket and remote state object were preserved.

## 21-Run Terraform Validation

Completed all 21 Terraform validation runs.

- Each run used a sequential VPC CIDR from 10.1.0.0/16 through 10.21.0.0/16.
- Each run produced a Terraform plan showing 18 resources to add, 0 changes, and 0 destructions.
- Each run has a corresponding resource map JPG.
- Each run has a timestamped Terraform plan TXT file.
- The infrastructure was destroyed after each run.
- The 21 runs are documented in the README validation table.

The purpose of these runs was to validate repeatable infrastructure deployment using different VPC CIDR ranges.
