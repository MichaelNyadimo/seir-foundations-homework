# Lesson 4 — VPC Notes

## Why Deploy EC2 Instances Across Three Public Subnets?

Deploying EC2 instances across three different public subnets allows them to operate in separate Availability Zones. This improves availability because an issue affecting one Availability Zone is less likely to affect all three instances. Each instance receives its own private IP address within its assigned subnet. Distributing instances across multiple Availability Zones also provides redundancy and supports fault tolerance. This architecture demonstrates how AWS networking can help keep applications available if one Availability Zone experiences a disruption.



\## BAM — Be A Man Extra Credit



\### BAM\_7.1 — VPC Subnet Math Verification



\*\*VPC CIDR:\*\* `10.1.0.0/16`



\*\*Subnet plan:\*\*



| Subnet | CIDR | Availability Zone |

|---|---|---|

| Public A | 10.1.1.0/24 | us-east-1a |

| Public B | 10.1.2.0/24 | us-east-1b |

| Public C | 10.1.3.0/24 | us-east-1c |

| Private A | 10.1.11.0/24 | us-east-1a |

| Private B | 10.1.12.0/24 | us-east-1b |

| Private C | 10.1.13.0/24 | us-east-1c |

| Private D | 10.1.21.0/24 | us-east-1a |

| Private E | 10.1.22.0/24 | us-east-1b |

| Private F | 10.1.23.0/24 | us-east-1c |



\*\*Hand-math verification:\*\*



\- VPC prefix: /16

\- Subnet prefix: /24

\- Host bits: 32 - 24 = 8

\- Total addresses per subnet: 2^8 = 256

\- AWS usable addresses: 256 - 5 = 251

\- Nine subnets fit within the VPC CIDR.

\- All nine subnet CIDR blocks are non-overlapping.



\*\*Conclusion:\*\* The original subnet plan is mathematically valid and fits within the `10.1.0.0/16` VPC.



\### Script comparison



Pending execution of the instructor's `check\_my\_vpc.py` script.



\### Deliberate overlap test



Pending. Record one actual `OVERLAPS` line from the script output.



### Original Public EC2 Instance IDs

| Subnet | EC2 Instance ID |
|---|---|
| Public A | `i-0e9803df0bc37e6c0` |
| Public B | `i-085b1865d6b559e19` |
| Public C | `i-00a03a8168c825ef2` |



Record the three original public EC2 instance IDs here.

