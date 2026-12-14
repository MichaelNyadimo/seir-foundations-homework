# Class 5 — Terraform VPC, Networking, and Remote State

## What Terraform Did

Terraform is an Infrastructure as Code (IaC) tool that allows me to create, manage, and destroy cloud infrastructure using configuration files.

I used `0-Auth.tf` to configure the AWS provider and select the Europe (Ireland) region (`eu-west-1`).

I used `1-VPC.tf` to define an AWS VPC resource named `aws_vpc.app1`, with the CIDR block `10.32.0.0/16`.

I used `2-Subnets.tf` to create six subnets across three Availability Zones. These included three public subnets and three private subnets.

I used `3-IGW.tf` to create an Internet Gateway for the VPC.

I used `4-NAT.tf` to create an Elastic IP address and a NAT Gateway in public subnet A.

I used `5-Route.tf` to create public and private route tables and associate them with the appropriate subnets.

I also created `outputs.tf` to display the VPC ID and CIDR block after deployment.

I initialized Terraform, reviewed execution plans, and applied the configurations. The initial VPC deployment created one resource. The complete networking deployment then successfully created 17 additional resources.

The final Terraform state contained 18 resources: one VPC and 17 networking resources.

## Remote State and S3 Backend

Terraform state keeps track of the infrastructure managed by Terraform. It records information about resources so Terraform can compare the configuration with the existing infrastructure.

Initially, my Class 5 Terraform configuration used local state. I then configured an Amazon S3 backend to store the Terraform state remotely.

I used `A-backend.tf` to configure the S3 bucket, state file key, AWS region, and encryption. The backend used the bucket `seir-tfstate-124118676173-michaelnyadimo` and the key `class5/terraform.tfstate`.

I ran `terraform init -migrate-state` to configure the S3 backend and migrate the existing state. I verified that the remote state object existed by using the AWS CLI `head-object` command.

Using remote state allows Terraform state to be stored separately from the local working directory. This is useful for maintaining access to infrastructure state and supporting collaborative infrastructure management.

After destroying the Class 5 network resources, I verified that the S3 state object remained accessible.

## Network Design

I created a VPC with the CIDR block `10.32.0.0/16` in the Ireland AWS region.

The VPC contains six subnets distributed across `eu-west-1a`, `eu-west-1b`, and `eu-west-1c`. Three subnets are public, and three are private.

The public subnets use the CIDR ranges `10.32.1.0/24`, `10.32.2.0/24`, and `10.32.3.0/24`. The private subnets use `10.32.11.0/24`, `10.32.12.0/24`, and `10.32.13.0/24`.

The Internet Gateway provides the VPC with a path to the internet through the public route table. The public subnets are associated with this route table.

The private subnets are associated with a separate private route table. A NAT Gateway in public subnet A provides the private subnet tier with an outbound internet path without requiring instances in those private subnets to have public IP addresses.

The route tables and subnet associations determine how network traffic moves between the subnets and external networks.

## NAT Gateway Design Question

**Why use a single NAT Gateway for this network instead of creating one NAT Gateway in every Availability Zone?**

A single NAT Gateway reduces infrastructure costs because only one NAT Gateway and its associated Elastic IP are required. It can provide outbound internet access for resources in all three private subnets through the private route table. However, this design creates a dependency on one Availability Zone and introduces a potential single point of failure. If that Availability Zone or NAT Gateway becomes unavailable, private subnet internet connectivity may be interrupted. Using a NAT Gateway in each Availability Zone would improve availability and reduce cross-AZ traffic, but it would increase costs.

## Mistakes I Made and Lessons Learned

- I initially questioned whether the AWS region should be US East or US West. The instructor's configuration required Europe (Ireland), `eu-west-1`.
- I initially used Google Cloud output references in an AWS Terraform configuration. I learned that output references must match resources declared in the same Terraform root module.
- I had to correct resource references in the NAT Gateway and route table files to match my existing subnet and Internet Gateway resource names.
- I learned that Terraform reports undeclared resource errors when a configuration references resources that do not exist in the root module.
- I learned to review the execution plan before applying infrastructure changes.
- I learned how to configure an S3 backend and verify that the remote state object exists.
- I learned to destroy the managed network resources while preserving the separately managed S3 state bucket.

## Commands I Now Know

```bash
whoami
date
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

AWS CLI verification:

```bash
aws s3api head-object \
  --bucket seir-tfstate-124118676173-michaelnyadimo \
  --key class5/terraform.tfstate \
  --region eu-west-1
```

## Final Deployment and Cleanup

The initial VPC deployment completed successfully with one resource added.

The full networking deployment completed successfully with 17 resources added and no changes or errors.

Terraform state showed 18 managed resources before cleanup.

I ran `terraform plan -destroy` and reviewed the plan, which showed 18 resources to destroy.

I then ran `terraform destroy`. Terraform successfully destroyed all 18 managed resources.

Finally, I ran `terraform state list` and confirmed that it returned no resources. I also verified that the S3 remote state object remained accessible after the cleanup.
