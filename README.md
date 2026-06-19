# AWS Cloud Project

A complete AWS infrastructure project provisioned with Terraform, demonstrating core cloud engineering skills.

## Architecture

```
Internet
    │
    ▼
Internet Gateway
    │
    ▼
┌─────────────────────────────────────┐
│  VPC (10.0.0.0/16)                  │
│                                     │
│  ┌──────────────────────────────┐   │
│  │  Public Subnet (10.0.1.0/24) │   │
│  │  EC2 + Docker App            │   │
│  │  NAT Gateway                 │   │
│  └──────────────────────────────┘   │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ Private Subnet (10.0.2.0/24) │   │
│  │  (reserved for databases)    │   │
│  └──────────────────────────────┘   │
└─────────────────────────────────────┘

AWS Managed Services (outside VPC):
- S3 Static Website
- Lambda + API Gateway
- CloudWatch Alarms + Dashboard
```

## Services

| Service | Purpose |
|---|---|
| VPC | Isolated network with public + private subnets |
| EC2 | Flask app running in Docker |
| NAT Gateway | Outbound internet for private subnet |
| S3 | Static website hosting |
| Lambda | Serverless function (Python 3.12) |
| API Gateway | HTTP endpoint → Lambda |
| CloudWatch | CPU alarm + dashboard |

## Project Structure

```
aws-cloud-project/
├── main.tf               # Root module - calls all modules
├── variables.tf          # Input variables
├── outputs.tf            # Output values
├── backend.tf            # S3 remote state
└── modules/
    ├── vpc/              # VPC, subnets, IGW, NAT, route tables
    ├── ec2/              # EC2 instance + security group + Docker
    ├── s3/               # S3 bucket + static website
    ├── lambda/           # Lambda + API Gateway
    └── cloudwatch/       # Alarms + SNS + Dashboard
```

## Prerequisites

- AWS CLI configured (`aws configure`)
- Terraform >= 1.0
- S3 bucket for remote state: `ahmed-terraform-state-2025`
- DynamoDB table for state lock: `terraform-state-lock`

## Usage

### 1. Clone the repo

```bash
git clone https://github.com/ahmedmaher-IT/aws-cloud-project.git
cd aws-cloud-project
```

### 2. Update variables

Edit `variables.tf` and set:
- `alarm_email` → your email address
- `bucket_name` → a globally unique S3 bucket name

### 3. Deploy

```bash
terraform init
terraform plan
terraform apply
```

### 4. Access the resources

After `terraform apply`, outputs will show:

```
ec2_public_ip     = "x.x.x.x"         → http://x.x.x.x  (Docker app)
api_gateway_url   = "https://..."      → Lambda endpoint
s3_bucket_name    = "..."              → Static website
```

### 5. Destroy (to avoid charges)

```bash
terraform destroy
```

## Skills Demonstrated

- Terraform modules and remote backend (S3 + DynamoDB)
- AWS networking: VPC, subnets, IGW, NAT Gateway, route tables
- EC2 with Docker via user_data
- S3 static website with bucket policy
- Serverless: Lambda + API Gateway (HTTP API)
- Monitoring: CloudWatch alarm + SNS email notification + dashboard
- Infrastructure as Code best practices

## Author

Ahmed Maher — Junior Cloud & DevOps Engineer
