# End-to-End Automated & Secure Cloud CI/CD Pipeline (DevSecOps)

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge&logo=github-actions&logoColor=white)
![Trivy](https://img.shields.io/badge/Trivy_Security-1904DA?style=for-the-badge&logo=aquasecurity&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS_EC2_%26_VPC-232F3E?style=for-the-badge&logo=amazon-aws&logoColor=white)
![Python](https://img.shields.io/badge/Python_Flask-3776AB?style=for-the-badge&logo=python&logoColor=white)

## Project Overview

This project demonstrates a production-style **DevSecOps CI/CD pipeline** and **Infrastructure as Code (IaC)** workflow. Every code push to the `main` branch automatically builds a hardened container image, scans it for OS and dependency vulnerabilities using **Trivy**, pushes verified images to **Docker Hub**, and deploys the application onto an **AWS EC2** instance provisioned via **Terraform**.

---

## Architecture & Workflow

```text
[Developer Push (GitHub)]
          │
          ▼
[GitHub Actions CI/CD]
   ├── 1. Build Hardened Docker Image (Non-root user, Python 3.12-slim)
   ├── 2. Trivy Vulnerability Scan (Fails build on CRITICAL/HIGH CVEs)
   └── 3. Push Verified Image to Docker Hub
          │
          ▼
[SSH Deployment to AWS EC2]
   └── Pull latest image & restart container cleanly
          ▲
          │ (Provisioned via IaC)
[Terraform Infrastructure]
   └── Custom VPC, Public Subnet, Internet Gateway, Security Group, EC2
