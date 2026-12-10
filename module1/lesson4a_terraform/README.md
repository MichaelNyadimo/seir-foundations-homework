\# Lesson 4A — Terraform Homework



\## Overview



This assignment demonstrates using Terraform to configure and manage AWS infrastructure. I initialized Terraform, validated the configuration, reviewed the execution plan, applied the configuration, and inspected the Terraform state.



\## AWS Configuration



| Setting | Value |

|---|---|

| AWS Provider | hashicorp/aws |

| AWS Region | eu-west-1 (Europe/Ireland) |

| Resource | aws\_vpc.app1 |

| VPC Name | app1 |

| CIDR Block | 10.32.0.0/16 |

| Owner | Chewbacca |

| Service | application1 |

| Planet | Mustafar |



\## Terraform Configuration Files



The `class5` directory contains:



\- `0-Auth.tf` — AWS provider and Terraform configuration.

\- `1-VPC.tf` — VPC resource definition.



\## Evidence Screenshots



| Screenshot | Description |

|---|---|

| `screenshots/tf\_prereq\_check.jpg` | AWS authentication, Terraform version, and prerequisite checks. |

| `screenshots/tf\_apply.jpg` | Terraform apply result and state inspection. |

| `screenshots/tf\_vpc\_console.jpg` | VPC visible in the AWS Console in Europe (Ireland). |



\## Terraform Commands Used



```bash

terraform init

terraform fmt

terraform validate

terraform plan

terraform apply

terraform state list

terraform state show aws\_vpc.app1

```



\## Result



Terraform successfully initialized and validated the configuration. The execution plan showed the intended VPC resource, and Terraform reported that no changes were needed during apply because the configuration matched the existing infrastructure.



The VPC resource is tracked in Terraform state as `aws\_vpc.app1`.



