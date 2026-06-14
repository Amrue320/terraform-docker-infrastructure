# Infrastructure Provisioning with Terraform and Docker

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform and Docker. The infrastructure is provisioned automatically through Terraform, which creates Docker networks and deploys containerized applications.

The objective of this project is to eliminate manual infrastructure creation and showcase automated provisioning, deployment, and lifecycle management using Terraform.

---

## Architecture

```text
Terraform
    │
    ▼
Docker Provider
    │
    ▼
Docker Network
    │
    ├── Frontend Container (Nginx)
    ├── Backend Container (Flask)
    └── MySQL Database Container
```

---

## Technologies Used

* Terraform
* Docker
* Docker Provider for Terraform
* Nginx
* Flask
* MySQL
* Git
* GitHub

---

## Project Structure

```text
terraform-docker-project/
│
├── frontend/
│   ├── Dockerfile
│   └── index.html
│
├── backend/
│   ├── app.py
│   ├── requirements.txt
│   └── Dockerfile
│
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── .gitignore
└── README.md
```

---

## Features

* Infrastructure as Code (IaC)
* Automated Docker Network Creation
* Automated Container Deployment
* Frontend Application Deployment
* Backend API Deployment
* MySQL Database Deployment
* Terraform State Management
* Infrastructure Lifecycle Automation
* Reproducible Development Environment

---

## Terraform Workflow

### Initialize Terraform

```bash
terraform init
```

Downloads required providers and initializes the Terraform workspace.

### Review Execution Plan

```bash
terraform plan
```

Displays the resources that Terraform will create.

### Deploy Infrastructure

```bash
terraform apply
```

Creates Docker resources automatically.

### Destroy Infrastructure

```bash
terraform destroy
```

Removes all provisioned resources managed by Terraform.

---

## Infrastructure Components

### Docker Network

Terraform provisions a dedicated Docker network to enable communication between containers.

### Frontend Container

* Nginx-based container
* Serves static web content
* Exposed through mapped host ports

### Backend Container

* Flask application
* Provides backend API functionality
* Connected to the shared Docker network

## Screenshots
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/ef30eb3e-481a-4ff2-a4ab-6f6411b05596" />
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/0e8b82b5-9c49-4833-b1d1-81af7faa46a1" />


### MySQL Container

* Database service
* Accessible from backend containers through Docker networking

---

## Learning Outcomes

Through this project, I gained hands-on experience with:

* Infrastructure as Code (IaC)
* Terraform Providers
* Terraform Resources
* Terraform State Management
* Docker Networking
* Container Lifecycle Management
* Multi-Container Deployments
* Infrastructure Automation
* DevOps Best Practices

---

## Future Enhancements

* Jenkins Integration for Automated Infrastructure Deployment
* Terraform Modules
* Remote State Storage
* AWS Infrastructure Provisioning
* Kubernetes Deployment
* Monitoring and Logging Integration

---

## Author

**Amruthesh S P**


