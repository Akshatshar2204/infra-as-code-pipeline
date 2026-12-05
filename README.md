# infra-as-code-pipeline

# Zero-Touch AWS ECS Deployment Pipeline

A fresher-level DevOps capstone project demonstrating automated infrastructure provisioning and application deployment using Terraform, GitHub Actions and AWS ECS Fargate.

## Technology Stack

- Git
- GitHub
- GitHub Actions
- Terraform
- Docker
- Amazon ECR
- Amazon ECS Fargate
- Application Load Balancer
- Amazon CloudWatch
- AWS IAM OIDC
- Python Flask
- Pytest

## CI/CD Flow

```text
Pull Request
     ↓
Terraform Format / Validate
     ↓
TFLint
     ↓
Pytest
     ↓
Docker Build
     ↓
ECR Push
     ↓
ECS Staging Deployment
     ↓
Merge to main
     ↓
Production Approval
     ↓
ECR Push
     ↓
ECS Production Deployment
     ↓
Health Monitoring
     ↓
Rollback on Failure

## Project Documentation

- [Architecture](docs/architecture.md)
- [Setup and Deployment Guide](docs/setup.md)
- [Production Operations and Rollback Runbook](docs/runbook.md)
- [AWS Cost Management and Cleanup](docs/cost.md)

## Infrastructure

Infrastructure is provisioned using Terraform and includes:

- AWS VPC and networking
- Amazon ECR repository
- Amazon ECS Fargate cluster and service
- Application Load Balancer
- IAM roles and policies
- CloudWatch logging

## Deployment and Security

- GitHub Actions for CI/CD automation
- AWS OIDC authentication without storing long-lived AWS access keys in GitHub
- Environment-specific staging and production deployments
- Terraform remote state management
- TFLint for Terraform static analysis
- ECS deployment monitoring and rollback
