# Lesson 4 — VPC Homework Evidence

## 1. VPC Configuration

- **VPC Name:** michael-homework-vpc
- **VPC ID:** `vpc-00d87c055bb298914`
- **VPC CIDR:** `10.1.0.0/16`
- **AWS Region:** us-east-1 (N. Virginia)
- **Availability Zones:** us-east-1a, us-east-1b, us-east-1c
- **Public Subnets:** 3
- **Private Subnets:** 6
- **DNS Hostnames:** Enabled
- **DNS Resolution:** Enabled

### Network Architecture

| Subnet    | Tier   | Availability Zone | CIDR         |
| --------- | ------ | ----------------- | ------------ |
| Public A  | Public | us-east-1a        | 10.1.1.0/24  |
| Public B  | Public | us-east-1b        | 10.1.2.0/24  |
| Public C  | Public | us-east-1c        | 10.1.3.0/24  |
| Private A | Tier 1 | us-east-1a        | 10.1.11.0/24 |
| Private B | Tier 1 | us-east-1b        | 10.1.12.0/24 |
| Private C | Tier 1 | us-east-1c        | 10.1.13.0/24 |
| Private A | Tier 2 | us-east-1a        | 10.1.21.0/24 |
| Private B | Tier 2 | us-east-1b        | 10.1.22.0/24 |
| Private C | Tier 2 | us-east-1c        | 10.1.23.0/24 |

### Route Tables

| Route Table              | Associated Subnets     | Route                                |
| ------------------------ | ---------------------- | ------------------------------------ |
| michael-public-rt        | Public A, B, C         | Local + Internet Gateway (0.0.0.0/0) |
| michael-private-tier1-rt | Private Tier 1 A, B, C | Local                                |
| michael-private-tier2-rt | Private Tier 2 A, B, C | Local                                |

## 2. EC2 Public Subnet Evidence

**Deployment date:** December 3, 2026
**Timezone:** America/Denver (MST)

| Field              | Public Subnet A                          | Public Subnet B                          | Public Subnet C                            |
| ------------------ | ---------------------------------------- | ---------------------------------------- | ------------------------------------------ |
| Availability Zone  | us-east-1a                               | us-east-1b                               | us-east-1c                                 |
| Public Subnet CIDR | 10.1.1.0/24                              | 10.1.2.0/24                              | 10.1.3.0/24                                |
| Private IPv4       | 10.1.1.109                               | 10.1.2.93                                | 10.1.3.252                                 |
| VPC ID             | vpc-00d87c055bb298914                    | vpc-00d87c055bb298914                    | vpc-00d87c055bb298914                      |
| Instance ID        | i-0e9803df0bc37e6c0                       |     i-085b1865d6b559e19
                  |i-00a03a8168c825ef2
                        |
| Public IPv4 DNS    | ec2-34-201-29-66.compute-1.amazonaws.com | ec2-18-205-28-11.compute-1.amazonaws.com | ec2-18-234-226-152.compute-1.amazonaws.com |
| Screenshot         | public_subnet_a.jpg                      | public_subnet_b.jpg                      | public_subnet_c.jpg                        |
| Terminated         | Pending cleanup                          | Pending cleanup                          | Pending cleanup                            |

## 3. EC2 Deployment Reflection

Deploying an EC2 instance in each of the three public subnets demonstrates how AWS can distribute resources across multiple Availability Zones. Each instance receives its own private IP address from its assigned subnet. This provides redundancy because an issue affecting one Availability Zone is less likely to affect all three instances. All three instances use the same VPC but belong to different public subnets. This setup demonstrates how subnet design and Availability Zones support application availability and fault tolerance.

## 4. VPC Design Reflection

**VPC CIDR:** 10.1.0.0/16
**AWS Region:** us-east-1

**Hardest Part of the VPC Design:**

The hardest part of the VPC design was planning the subnet CIDR ranges so that all nine subnets fit within the VPC without overlapping. I also had to make sure the public subnets were configured with the correct route table and internet access while keeping the private subnets separate. Deploying the EC2 instances across three Availability Zones helped me understand how the network design supports availability and organization.

## 5. Cisco Binary Game

- **High Score:** 3,700 points
- **First-Try Score:** 2,250 points
- **Longest Question:** The hard "Design under constraints" subnetting challenge: divide the 10.50.0.0/16 network into 3 public subnets supporting at least 200 usable IPs each and 6 private subnets supporting at least 1,000 usable IPs each, across 3 Availability Zones, without overlapping CIDR ranges.

**Screenshot:** `binary_game_high_score.jpg`

## 6. Subnetting Practice

- **Total Questions:** 20
- **Theo's Practice Questions:** 7
- **Easy Questions:** 5
- **Medium Questions:** 5
- **Hard Questions:** 3

## 7. Required Screenshots

| Screenshot                 | Status   |
| -------------------------- | -------- |
| Maarek_Section27_quiz.jpg  | Captured |
| public_subnet_a.jpg        | Captured |
| public_subnet_b.jpg        | Captured |
| public_subnet_c.jpg        | Captured |
| binary_game_high_score.jpg | Captured |

## 8. Homework Checklist

- [x] Network architecture file created
- [x] VPC created
- [x] Three public subnets created
- [x] Six private subnets created
- [x] DNS hostnames enabled
- [x] Internet Gateway attached
- [x] Public route table configured
- [x] Three EC2 instances launched in separate public subnets
- [x] HTTP security group configured
- [x] Three EC2 web pages verified
- [x] Three public subnet screenshots captured
- [x] Maarek Section 27 quiz screenshot saved
- [x] Cisco Binary Game screenshot saved
- [x] Subnetting practice completed (20 questions)
- [x] Lesson 4 notes completed
- [x] README evidence updated with rebuilt VPC details
- [x] All three EC2 instances terminated
- [x] EBS volumes checked
- [x] Elastic IPs checked
- [x] VPC deleted

## 9. AWS Cleanup

**EC2 Instances:**

- michael-public-ec2-a — deleted
- michael-public-ec2-b — deleted
- michael-public-ec2-c — deleted

**EBS Volumes:** deleted

**Elastic IPs:** deleted

**VPC:** `vpc-00d87c055bb298914` — deleted
