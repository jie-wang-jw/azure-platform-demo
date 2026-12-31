# Azure Platform Deployment Demo

Small Azure platform engineering project designed for demo use.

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
cd app
docker build -t azure-platform-demo:local .
docker run -p 8080:8080 azure-platform-demo:local
```

## Terraform

```powershell
cd infra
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
