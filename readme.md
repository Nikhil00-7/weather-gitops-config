                                    End-to-End GitOps Deployment on Amazon EKS using Terraform, Helm, and ArgoCD


## Problem Statement

In traditional deployment approaches, infrastructure provisioning and application deployments are often done manually or through separate processes. This leads to several challenges:
- **Configuration drift** between Git and the actual cluster state
- **Slow and error-prone deployments** with high risk of downtime
- **Inconsistent environments** across development, staging, and production
- **Difficult rollback** and lack of version control for infrastructure and application changes
- **Manual effort** required for scaling and managing Kubernetes resources

To solve these problems, I built an **end-to-end GitOps-based deployment pipeline** that treats Git as the single source of truth for both infrastructure and applications. This project demonstrates how to achieve **automated, consistent, reliable, and observable deployments** on Amazon EKS using modern DevOps practices.


##  Project Overview

This project demonstrates an end-to-end cloud-native deployment workflow using GitOps and Infrastructure as Code (IaC) principles to deploy a containerized full-stack application on Amazon EKS.

The system automates both infrastructure provisioning and application deployment by integrating modern DevOps tools such as Terraform, Helm, and Argo CD. Infrastructure components like networking, the Kubernetes cluster, and DNS configuration are provisioned using Terraform, while the application is deployed and managed through GitOps workflows.

The application follows a two-tier architecture consisting of a React-based frontend served through Nginx and a backend API service running inside Kubernetes pods. Both services are containerized using Docker and deployed on a managed Kubernetes cluster provided by Amazon EKS.

Using the GitOps approach with Argo CD, the Git repository acts as the single source of truth. Any changes pushed to the repository automatically trigger synchronization with the Kubernetes cluster, ensuring that the cluster state always matches the desired configuration defined in Git.

To expose the application externally, a Kubernetes Ingress resource routes incoming traffic to the appropriate services inside the cluster. The frontend service delivers the user interface, while API requests are routed internally to the backend service. Additionally, the backend layer is configured with Horizontal Pod Autoscaling (HPA) to automatically scale based on resource utilization, improving system reliability and performance under varying loads.

Overall, this project showcases how modern DevOps practices—such as GitOps, container orchestration, declarative infrastructure, and automated scaling—can be combined to build a scalable and maintainable cloud deployment architecture.

The goal of this repository is to showcase a **production-style GitOps deployment architecture** suitable for learning and DevOps portfolio demonstrations.



#  Architecture

This project uses GitOps and Infrastructure as Code (IaC) to automate both infrastructure provisioning and application deployment on Amazon EKS. The architecture is divided into two main layers: the Infrastructure & GitOps layer and the Runtime Kubernetes layer.


1. Infrastructure and GitOps Layer

Infrastructure is defined using Terraform and stored in a Git repository. Terraform provisions the required AWS resources, including the VPC, networking configuration, IAM roles, and the Kubernetes cluster on Amazon EKS. DNS management is handled using Amazon Route 53.

The application repository contains the containerized frontend and backend services along with Kubernetes configurations and Helm charts.

Applications are packaged using Helm, which simplifies deployment and management of Kubernetes resources.

Deployment is automated using Argo CD, which continuously monitors the Git repository and synchronizes the Kubernetes cluster with the desired configuration defined in Git.


2. Runtime Kubernetes Architecture

Once deployed, the application runs inside a Kubernetes cluster on Amazon EKS. The system follows a two-tier architecture consisting of a frontend service and a backend API service.

Ingress Layer

External traffic enters the cluster through a Kubernetes Ingress resource, which routes requests to the appropriate service.

Example routing:

/        → Frontend Service
/api/*   → Backend Service
Frontend Service

The frontend is a React single-page application served using Nginx. It runs inside Kubernetes pods and provides the user interface for the application.

Backend Service

The backend service exposes REST APIs and handles application logic. Backend pods run inside the Kubernetes cluster and communicate internally with the frontend service.

Autoscaling

The backend layer uses Horizontal Pod Autoscaling (HPA) to automatically scale pods based on resource usage, ensuring the application can handle varying workloads efficiently.



Tech Stack

This section lists the main tools used in the project.

Tools used include:
* Terraform
* Helm
* Argo CD
* Kubernetes
* Docker
* Amazon EKS



## GitOps Deployment Workflow

The deployment process in this project follows a GitOps-based workflow, where the Git repository acts as the single source of truth for both infrastructure and application configuration. The workflow automates the provisioning of infrastructure and the deployment of applications to a Kubernetes cluster running on Amazon EKS.

1. Infrastructure Provisioning

The cloud infrastructure is defined using Terraform.
Terraform scripts provision all required AWS resources, including the VPC, networking components, IAM roles, and the Kubernetes cluster on Amazon EKS. This ensures that the infrastructure can be recreated consistently and managed using Infrastructure as Code principles.

2. Application Packaging

The frontend and backend applications are containerized using Docker and packaged using Helm charts. Helm provides reusable templates that simplify the deployment and configuration of Kubernetes resources such as Deployments, Services, and Ingress.

3. GitOps Monitoring

The Git repository contains the Helm charts and Kubernetes configuration files.
Argo CD continuously monitors the repository for any changes in the application configuration or deployment manifests.

4. Automatic Synchronization

When new changes are pushed to the repository, Argo CD detects the update and automatically synchronizes the Kubernetes cluster with the desired state defined in Git. This ensures that the cluster always matches the configuration stored in the repository and prevents configuration drift.

5. Application Deployment

During synchronization, Kubernetes resources are created or updated in the cluster. The frontend and backend services are deployed as pods inside the Kubernetes cluster running on Amazon EKS.

6. External Access

User requests enter the cluster through a Kubernetes Ingress resource, which routes traffic to the appropriate service based on the request path. The frontend serves the user interface, while API requests are routed internally to the backend service.



#  Deployment Steps

1) Provision Infrastructure

Initialize Terraform

```bash
cd infrastructure/terraform
terraform init
```

Apply Infrastructure

```bash
terraform apply
```

---

2) Install ArgoCD

```bash
kubectl create namespace argocd

kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

---

3)  Access ArgoCD

Get ArgoCD admin password:

```bash
kubectl -n argocd get secret argocd-initial-admin-secret \
-o jsonpath="{.data.password}" | base64 -d
```

Port forward:

```bash
kubectl port-forward svc/argocd-server -n argocd 8080:443
```

Access UI:

```
https://localhost:8080
```

---

4)  Connect Git Repository to ArgoCD

Add your Git repository to ArgoCD and create applications for:

* Backend Helm Chart
* Frontend Helm Chart

ArgoCD will automatically deploy the applications to the cluster.

---

5) Ingress Configuration

Ingress resources are defined inside each Helm chart:

```
templates/ingress.yaml
```

Ingress allows external access to services inside the Kubernetes cluster.

Example:

```
Frontend → / → frontend-service
Backend → /api → backend-service
```

---

# 🎯 Key Features

* GitOps based deployment
* Infrastructure as Code using Terraform
* Helm charts for application packaging
* Continuous deployment with ArgoCD
* Kubernetes Ingress routing
* Clean modular repository structure

---

# 📈 Future Improvements

* Add **Jenkins CI/CD pipeline**
* Add **monitoring with Prometheus & Grafana**
* Add **logging with ELK stack**
* Implement **multi-environment GitOps (dev / staging / prod)**

---

# 👨‍💻 Author

DevOps / Cloud Learning Project

Created for learning **GitOps, Kubernetes, and Infrastructure Automation**.



