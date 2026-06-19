# AWS Infrastructure Automation using Terraform

## Overview
This project demonstrates a modular Terraform architecture to provision 
AWS infrastructure using Infrastructure as Code (IaC) in the ap-south-1 
(Mumbai) region.

## Architecture
```
VPC (10.0.0.0/16)
├── Public Subnet AZ-a  (10.0.1.0/24) → IGW → Internet
├── Public Subnet AZ-b  (10.0.2.0/24) → IGW → Internet
├── Private Subnet AZ-a (10.0.3.0/24) → NAT Gateway
└── Private Subnet AZ-b (10.0.4.0/24) → NAT Gateway
```

## Modules

| Module            | Service                        | Description                                      |
|-------------------|--------------------------------|--------------------------------------------------|
| vpc               | Amazon VPC                     | VPC, Subnets, IGW, NAT Gateways, Route Tables   |
| alb               | Application Load Balancer      | Public ALB, Target Group, HTTP Listener          |
| asg               | Auto Scaling Group             | Launch Template, ASG, Scaling Policies           |
| ec2               | EC2                            | Bastion Host, Elastic IP, Security Group         |
| rds               | Relational Database Service    | MySQL DB Instance, Subnet Group                  |
| s3                | Simple Storage Service         | S3 Bucket, Versioning, Encryption, Lifecycle     |
| iam               | Identity and Access Management | EC2 Role, Lambda Role, Instance Profile          |
| lambda            | Lambda                         | Python Function, S3 Trigger, CloudWatch Logs     |
| route53           | Route53                        | Hosted Zone, A Records, WWW Records              |
| sns               | Simple Notification Service    | SNS Topic, Email Subscription, CloudWatch Alarm  |
| sqs               | Simple Queue Service           | Main Queue, Dead Letter Queue, SNS Subscription  |
| ebs               | Elastic Block Store            | Encrypted EBS Volume, EC2 Attachment             |
| efs               | Elastic File System            | EFS File System, Mount Targets                   |
| elastic-beanstalk | Elastic Beanstalk              | Application, Environment, Auto Scaling           |

## Project Structure
```
Terraform/
├── provider.tf
├── variables.tf
├── outputs.tf
├── modules.tf
├── terraform.tfvars
├── README.md
└── Modules/
    └── AWS/
        ├── vpc/
        ├── alb/
        ├── asg/
        ├── ec2/
        ├── ebs/
        ├── efs/
        ├── iam/
        ├── lambda/
        ├── rds/
        ├── route53/
        ├── s3/
        ├── sns/
        ├── sqs/
        └── elastic-beanstalk/
```

## Prerequisites
- Terraform >= 1.5.0
- AWS CLI configured with credentials
- IAM user with sufficient permissions

## Usage

### 1. Clone the repository
```bash
git clone <your-repo-url>
cd Terraform
```

### 2. Configure AWS credentials
```bash
aws configure
```

### 3. Initialize Terraform
```bash
terraform init
```

### 4. Validate configuration
```bash
terraform validate
```

### 5. Preview changes
```bash
terraform plan -out=tfplan
```

### 6. Deploy infrastructure
```bash
terraform apply tfplan
```

### 7. Destroy infrastructure
```bash
terraform destroy
```

## Region
`ap-south-1` — Mumbai, India

## Author
Jeeva

## Course
Multi Cloud and DevOps — AWS + Azure