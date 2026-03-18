# Terraform | AWS Infrastructure Automation

Automated provisioning of a production-grade AWS environment using Terraform Infrastructure as Code (IaC).
Reduced manual cloud setup time by ~80% through fully repeatable, version-controlled deployments.

---

## Architecture

```
AWS (ap-south-1)
└── VPC (10.0.0.0/16)
     └── Public Subnet (10.0.1.0/24)
          ├── EC2 Instance (t3.micro · Amazon Linux 2)
          │    └── IAM Instance Profile → S3 access policy
          ├── Security Group (SSH :22 · HTTP :80)
          └── Internet Gateway + Route Table
S3 Bucket (versioned · AES256 encrypted · public access blocked)
IAM Role + Least-privilege S3 policy
```

---

## Resources Provisioned (16 total)

| Module | Resource | Details |
|--------|----------|---------|
| vpc | aws_vpc | CIDR 10.0.0.0/16, DNS enabled |
| vpc | aws_subnet | Public subnet, 10.0.1.0/24, ap-south-1a |
| vpc | aws_internet_gateway | Attached to VPC |
| vpc | aws_route_table | Routes 0.0.0.0/0 to IGW |
| vpc | aws_route_table_association | Links subnet to route table |
| ec2 | aws_instance | t3.micro, Amazon Linux 2 |
| ec2 | aws_security_group | Inbound SSH (22) + HTTP (80) |
| s3 | aws_s3_bucket | Versioning + AES256 encryption |
| s3 | aws_s3_bucket_versioning | Enabled |
| s3 | aws_s3_bucket_server_side_encryption_configuration | AES256 |
| s3 | aws_s3_bucket_public_access_block | All public access blocked |
| s3 | random_id | Unique bucket name suffix |
| iam | aws_iam_role | EC2 assume role policy |
| iam | aws_iam_policy | Least-privilege S3 access |
| iam | aws_iam_role_policy_attachment | Attaches policy to role |
| iam | aws_iam_instance_profile | Attached to EC2 |

---

## Project Structure

```
terraform-aws/
├── main.tf                  # Root module — providers + module calls
├── variables.tf             # Input variable declarations
├── outputs.tf               # EC2 IP, S3 bucket name, VPC ID
├── terraform.tfvars         # Variable values (gitignored)
├── .gitignore
└── modules/
    ├── vpc/
    │   ├── main.tf          # VPC, subnet, IGW, route table
    │   ├── variables.tf
    │   └── outputs.tf
    ├── ec2/
    │   ├── main.tf          # EC2 instance + security group
    │   ├── variables.tf
    │   └── outputs.tf
    ├── s3/
    │   ├── main.tf          # S3 bucket, versioning, encryption
    │   ├── variables.tf
    │   └── outputs.tf
    └── iam/
        ├── main.tf          # IAM role, policy, instance profile
        ├── variables.tf
        └── outputs.tf
```

---

## Prerequisites

- Terraform >= 1.7.0
- AWS CLI configured (`aws configure`)
- AWS account with IAM user (AdministratorAccess for provisioning)

---

## Usage

```bash
# Clone the repo
git clone https://github.com/sb9007/terraform-aws.git
cd terraform-aws

# Initialise — downloads AWS + random providers
terraform init

# Validate syntax
terraform validate

# Preview what will be created
terraform plan

# Deploy all 16 resources (~2-3 minutes)
terraform apply

# Destroy when done (avoid charges)
terraform destroy
```

---

## Sample Output

```
Apply complete! Resources: 16 added, 0 changed, 0 destroyed.

Outputs:

ec2_public_ip  = "43.205.135.113"
s3_bucket_name = "terraform-aws-infra-bucket-fbc8569f"
vpc_id         = "vpc-02b894541bf796bc7"
```

---

## Key Concepts Demonstrated

- **Modular Terraform** — reusable, isolated modules for vpc, ec2, s3, iam
- **Least-privilege IAM** — EC2 has only the S3 permissions it needs, nothing more
- **Dynamic resource naming** — `random_id` ensures globally unique S3 bucket names
- **Data sources** — AMI fetched dynamically, always picks latest Amazon Linux 2
- **Infrastructure tagging** — every resource tagged with `Name` and `Project`
- **Security hardening** — S3 public access fully blocked, versioning and encryption enabled

---

## Technologies

![Terraform](https://img.shields.io/badge/Terraform-1.7+-623CE4?logo=terraform)
![AWS](https://img.shields.io/badge/AWS-ap--south--1-FF9900?logo=amazonaws)
![EC2](https://img.shields.io/badge/EC2-t3.micro-FF9900?logo=amazonaws)
![S3](https://img.shields.io/badge/S3-Versioned-569A31?logo=amazons3)
