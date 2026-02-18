# Terraform Multi-Environment AWS Infrastructure

## Project Overview
This project demonstrates provisioning and managing multi-environment infrastructure on AWS using Terraform. It uses Terraform workspaces to isolate environments (dev, staging, prod) while reusing the same codebase.

## Tools & Technologies
- Terraform
- AWS EC2
- AWS VPC
- Amazon S3 (remote backend)
- Amazon DynamoDB (state locking)
- AWS CLI

## Project Structure
terraform-multi-envi/
├── backend.tf
├── provider.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── envs/
│   ├── dev.tfvars
│   ├── staging.tfvars
│   └── prod.tfvars
├── modules/
│   ├── vpc/
│   └── ec2/
└── README.md

## Environments
- dev (t2.micro)
- staging (t2.small)
- prod (configurable)

Each environment has its own VPC, EC2 instance, and Terraform state.

## Backend Configuration
Terraform state is stored remotely in Amazon S3 with state locking enabled using Amazon DynamoDB to prevent concurrent modifications.

## Setup Steps
1. Configure AWS CLI using `aws configure`
2. Initialize Terraform: `terraform init -reconfigure`
3. Create workspaces:
   - terraform workspace new dev
   - terraform workspace new staging
   - terraform workspace new prod
4. Deploy environment:
   - terraform workspace select dev
   - terraform apply -var-file=envs/dev.tfvars

## Outputs
Terraform outputs the public IP address of the EC2 instance after deployment.

## Achievements
- Multi-environment infrastructure
- Workspace-based isolation
- Remote backend with locking
- Modular Terraform design
- Successful AWS deployment

## Notes
Screenshots are not included. Terraform state and AWS resources serve as proof of deployment.

## Conclusion
This project follows Infrastructure as Code best practices using Terraform on AWS, providing a scalable and reusable multi-environment setup.
