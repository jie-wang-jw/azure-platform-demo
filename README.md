# Azure Platform Deployment Demo

Small Azure platform engineering project designed for resume and interview use.

## What It Demonstrates

- Infrastructure provisioning with Terraform
- Containerized deployment with Docker
- Azure-native hosting with Container Apps
- CI/CD automation with GitHub Actions
- Basic operational visibility with Log Analytics

## Architecture

```text
Developer -> GitHub -> GitHub Actions -> Azure Container Registry -> Azure Container Apps
                           |
                           -> Terraform -> Azure Resource Group / Container Apps Environment / Log Analytics
```

## Local Run

```powershell
cd C:\projects\Resume\Azure\azure-platform-demo\app
docker build -t azure-platform-demo:local .
docker run -p 8080:8080 azure-platform-demo:local
```

## Terraform

```powershell
cd C:\projects\Resume\Azure\azure-platform-demo\infra
Copy-Item terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

## Deployment

1. Build and push the image to ACR
2. Create the Container App
3. Validate the public endpoint
4. Review logs with Azure CLI
5. Push to GitHub to trigger the workflow

## Suggested Resume Entry

**Azure Platform Deployment Demo | Personal Project**

- Provisioned Azure infrastructure using Terraform, including Resource Group, Azure Container Registry, Container Apps environment, and Log Analytics workspace
- Containerized and deployed a Python API to Azure Container Apps with environment-based configuration
- Built a GitHub Actions CI/CD pipeline to automate image build, push, and deployment
- Enabled centralized logging and health validation to improve troubleshooting visibility and operational consistency
