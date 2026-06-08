# Cloud Native Platform on AWS

## Overview

Production-style Platform Engineering and DevOps project built on AWS to gain hands-on experience with Infrastructure as Code, Kubernetes, CI/CD, and Observability.

The goal of this project is to design, build, deploy, and operate a cloud-native platform using industry-standard tools and practices.

## Technology Stack

* Terraform
* AWS VPC
* AWS IAM
* Amazon ECR
* Amazon EKS
* Docker
* Kubernetes
* Helm
* Jenkins
* Prometheus
* Grafana

---

## Architecture

```text
Developer
    │
    ▼
 GitHub
    │
    ▼
 Jenkins
    │
    ▼
 Docker Build
    │
    ▼
 Amazon ECR
    │
    ▼
 Helm Deployment
    │
    ▼
 Amazon EKS
    │
    ▼
 Kubernetes
(Deployment, Service, Ingress,
 ConfigMap, Secret, HPA)
    │
    ▼
 Prometheus
    │
    ▼
 Grafana
```

---

## Infrastructure Architecture

```text
AWS VPC
├── Public Subnet A
├── Public Subnet C
├── Private Subnet A
├── Private Subnet C
├── Internet Gateway
├── NAT Gateway
└── Route Tables

Amazon EKS
├── Control Plane
└── Managed Node Group
    ├── Worker Node 1
    └── Worker Node 2
```

---

## Current Progress

### Terraform Infrastructure

* [x] VPC
* [x] Public Subnets
* [x] Private Subnets
* [x] Internet Gateway
* [x] NAT Gateway
* [x] Route Tables
* [x] Security Groups
* [x] IAM Roles
* [x] ECR Repository
* [x] EKS Cluster
* [x] EKS Managed Node Group

### Kubernetes

* [x] Configure kubectl
* [x] Deploy NGINX application
* [x] Create Kubernetes Service
* [x] Provision AWS Load Balancer
* [x] Verify workload deployment on EKS

### Upcoming Phases

* [ ] Containerize custom application
* [ ] Push application image to ECR
* [ ] Deploy custom application to EKS
* [ ] ConfigMap
* [ ] Secret
* [ ] Ingress Controller
* [ ] Horizontal Pod Autoscaler (HPA)
* [ ] Helm Chart Deployment
* [ ] Jenkins CI/CD Pipeline
* [ ] Prometheus Monitoring
* [ ] Grafana Dashboards

---

## Repository Structure

```text
terraform/
├── environments/
│   └── dev/
└── modules/
    ├── vpc/
    ├── iam/
    ├── security-groups/
    ├── ecr/
    └── eks/

kubernetes/
helm/
jenkins/
monitoring/
app/
docs/
```

---

## Key Learnings

* Built AWS infrastructure using reusable Terraform modules.
* Designed a VPC with public and private subnets.
* Implemented IAM roles and security groups for EKS.
* Provisioned an Amazon EKS cluster and managed node group.
* Troubleshot EKS node group provisioning failures using Auto Scaling Group events.
* Deployed workloads to Kubernetes and exposed services using an AWS Load Balancer.

---

## Project Status

🚧 In Progress

Current milestone completed: Terraform Infrastructure + Amazon EKS + First Kubernetes Workload Deployment.
