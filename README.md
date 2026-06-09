# Cloud Infrastructure Provisioning & CI/CD Automation

## 🚀 Project Overview
This project demonstrates a complete, automated cloud infrastructure setup. It provisions AWS resources using Infrastructure as Code (IaC), containerizes a web application, automates the build process via a CI/CD pipeline, and implements continuous monitoring.

## 🛠️ Tech Stack
* **Cloud Provider:** AWS (EC2, Security Groups)
* **Infrastructure as Code (IaC):** Terraform
* **Containerization:** Docker & Docker Compose
* **CI/CD:** GitHub Actions
* **Monitoring:** Prometheus & Grafana
* **OS:** Linux (Ubuntu 22.04)

## 🏗️ Architecture Flow
1. **Developer Push:** Code is pushed to the `main` branch.
2. **CI Pipeline:** GitHub Actions detects the push, builds a new Docker image from the `app/` directory, and pushes it to Docker Hub.
3. **Provisioning:** Terraform provisions an AWS EC2 instance and configures a Security Group allowing ports `80` (Web), `22` (SSH), `3000` (Grafana), and `9090` (Prometheus).
4. **Deployment & Monitoring:** The EC2 `user_data` script automatically installs Docker, pulls the latest application image, and starts Prometheus and Grafana via Docker Compose.

## ⚙️ How to Deploy

### 1. Prerequisites
* AWS CLI configured with your credentials.
* Terraform installed on your local machine.
* A Docker Hub account.

### 2. Infrastructure Deployment
Navigate to the terraform directory and apply the configuration:
```bash
cd terraform
terraform init
terraform plan
terraform apply -auto-approve
