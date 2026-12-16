# Infrastructure as Code Using Terraform and LocalStack

## Cloud Computing Internship – Task 3

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform to automatically provision AWS cloud resources in a local environment using LocalStack.

The infrastructure includes Amazon S3 for cloud storage, DynamoDB for metadata management, and S3 bucket versioning for object version management.

## Objectives

- Understand Infrastructure as Code.
- Automate cloud resource provisioning.
- Configure AWS services using Terraform.
- Manage infrastructure using Terraform state.
- Simulate AWS services locally without real AWS charges.

## Technologies Used

- Terraform
- HashiCorp AWS Provider
- LocalStack
- Docker
- Docker Compose
- Amazon S3
- Amazon DynamoDB
- HCL (HashiCorp Configuration Language)
- VS Code

## System Architecture

```text
Terraform Configuration
         |
         v
Terraform AWS Provider
         |
         v
LocalStack (Docker Container)
         |
         +---- Amazon S3 Bucket
         |
         +---- S3 Bucket Versioning
         |
         +---- DynamoDB Table
```

## Project Structure

```text
Task3_Terraform/
|-- main.tf
|-- variables.tf
|-- outputs.tf
|-- docker-compose.yml
|-- .terraform.lock.hcl
|-- .gitignore
|-- README.md
```

## Infrastructure Resources

| Resource | Configuration |
|---|---|
| S3 Bucket | terraform-cloud-storage |
| DynamoDB Table | TerraformFileMetadata |
| S3 Versioning | Enabled |
| AWS Region | us-east-1 |
| LocalStack Endpoint | http://localhost:4567 |
| Container | terraform-localstack |

## Installation and Execution

### 1. Start LocalStack

```bash
docker compose up -d
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Format Configuration

```bash
terraform fmt
```

### 4. Validate Configuration

```bash
terraform validate
```

### 5. Generate Infrastructure Plan

```bash
terraform plan
```

### 6. Provision Infrastructure

```bash
terraform apply
```

Enter `yes` when prompted.

## Resource Verification

### Verify S3 Bucket

```bash
docker exec terraform-localstack awslocal s3 ls
```

### Verify DynamoDB Table

```bash
docker exec terraform-localstack awslocal dynamodb list-tables
```

### Verify S3 Versioning

```bash
docker exec terraform-localstack awslocal s3api get-bucket-versioning --bucket terraform-cloud-storage
```

### Verify Terraform State

```bash
terraform state list
```

## Execution Result

```text
Apply complete!
Resources: 3 added, 0 changed, 0 destroyed.
```

All three Terraform-managed resources were successfully provisioned and independently verified using AWS CLI commands through LocalStack.

## Infrastructure Cleanup

To remove the provisioned infrastructure when it is no longer required:

```bash
terraform destroy
```

Enter `yes` to confirm resource deletion.

Stop the LocalStack container:

```bash
docker compose down
```

## Key Benefits

- Automated infrastructure provisioning
- Reusable configuration
- Reduced manual configuration
- Infrastructure version control
- Consistent development environments
- Cost-effective cloud learning

## Security and Cost Management

This project uses LocalStack Community Edition to emulate AWS services locally without requiring paid AWS infrastructure.

Terraform state files, provider binaries, environment files and local application data are excluded from version control using `.gitignore`.

## Conclusion

This project successfully demonstrates automated cloud infrastructure provisioning using Terraform, Docker and LocalStack. It provides practical experience in Infrastructure as Code, cloud resource management and infrastructure verification.

## Developed By

Rupashree

Cloud Computing Internship – Task 3