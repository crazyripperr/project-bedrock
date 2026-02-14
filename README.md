# Project Bedrock - AWS EKS Deployment

**Student**: Emmanuel Achioyamen  
**Student ID**: ALT-SOE-025-1428  
**Project**: barakat-2025-capstone  
**Date**: February 14, 2026

---

# Project Overview

This project deploys a complete cloud-native infrastructure on AWS using:
- **Amazon EKS** (Kubernetes 1.30)
- **VPC** with public/private subnets
- **S3** for asset storage with Lambda triggers
- **AWS Retail Store Sample App** running in Kubernetes

---

## 🏗️ Infrastructure Components

### 1. **VPC & Networking**
- VPC CIDR: `10.0.0.0/16`
- 2 Public Subnets: `10.0.101.0/24`, `10.0.102.0/24`
- 2 Private Subnets: `10.0.1.0/24`, `10.0.2.0/24`
- NAT Gateway for private subnet internet access
- Internet Gateway for public subnets

### 2. **EKS Cluster**
- **Name**: `project-bedrock-cluster`
- **Version**: Kubernetes 1.30
- **Node Group**: 2x t3.small instances
- **CloudWatch Logging**: All 5 log types enabled (api, audit, authenticator, controllerManager, scheduler)

### 3. **S3 Bucket**
- **Name**: `bedrock-assets-alt-soe-025-1428`
- **Features**: Versioning enabled, Public access blocked
- **Lambda Trigger**: Automatic processing on file upload

### 4. **Lambda Function**
- **Name**: `bedrock-asset-processor`
- **Runtime**: Python 3.11
- **Trigger**: S3 ObjectCreated events
- **Function**: Logs uploaded file details to CloudWatch

### 5. **Application**
- **Name**: AWS Retail Store Sample App
- **Namespace**: `retail-app`
- **Services**: UI (LoadBalancer), Catalog
- **URL**: http://a91e722ce69b648b4a09dce0d9411e28-95529893.us-east-1.elb.amazonaws.com

---

## 👤 IAM User: bedrock-dev-view

### Permissions:
1. **AWS Console**: ReadOnlyAccess (view all resources, no modifications)
2. **Kubernetes**: view-only-role (get/list/watch pods, services, deployments)

### Verification:
```bash
# ✅ Works (view pods)
kubectl get pods -n retail-app

# ❌ Fails (delete forbidden)
kubectl delete pod -n retail-app <pod-name>
```

### Console Access:
- **URL**: https://839868753870.signin.aws.amazon.com/console
- **Username**: bedrock-dev-view
- **Password**: TempPassword123! (change on first login)

---

## 🚀 Deployment Steps

### Prerequisites
- AWS CLI configured
- kubectl installed
- Terraform >= 1.14.0
- Helm >= 3.0

### Step 1: Deploy Infrastructure
```bash
cd ~/project-bedrock/terraform
terraform init
terraform apply
```

### Step 2: Configure kubectl
```bash
aws eks update-kubeconfig --region us-east-1 --name project-bedrock-cluster
```

### Step 3: Deploy Application
```bash
kubectl create namespace retail-app
kubectl apply -f ~/project-bedrock/minimal-retail.yaml
```

### Step 4: Verify Deployment
```bash
kubectl get pods -n retail-app
kubectl get svc ui -n retail-app
```

---

## ✅ Testing & Verification

### Test 1: Application Access
```bash
# Get LoadBalancer URL
kubectl get svc ui -n retail-app

# Access in browser
http://a91e722ce69b648b4a09dce0d9411e28-95529893.us-east-1.elb.amazonaws.com
```

### Test 2: S3 + Lambda Integration
```bash
# Upload test file
echo "Test" > test.jpg
aws s3 cp test.jpg s3://bedrock-assets-alt-soe-025-1428/

# Check Lambda logs
aws logs tail /aws/lambda/bedrock-asset-processor --follow
```

### Test 3: IAM User Permissions
```bash
# Test as bedrock-dev-view user
kubectl get pods -n retail-app --kubeconfig ~/.kube/config-bedrock-dev-view

# Should succeed (read-only)
```

---

## 📊 Resources Created

| Resource Type | Name | Status |
|--------------|------|--------|
| VPC | project-bedrock-vpc | ✅ Active |
| EKS Cluster | project-bedrock-cluster | ✅ Active |
| S3 Bucket | bedrock-assets-alt-soe-025-1428 | ✅ Active |
| Lambda Function | bedrock-asset-processor | ✅ Active |
| IAM User | bedrock-dev-view | ✅ Active |
| K8s Namespace | retail-app | ✅ Active |
| K8s Pods | ui, catalog | ✅ Running |

---

## 🗂️ Project Structure
```
project-bedrock/
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── providers.tf
│   ├── versions.tf
│   └── outputs.tf
├── lambda/
│   └── asset-processor/
│       └── index.py
├── kubernetes/
│   └── k8s-rbac-view-only.yaml
├── minimal-retail.yaml
├── grading-complete.json
├── iam-user-details.txt
├── deployment-info.txt
└── README.md
```
# CI/CD PIPELINE IMPLEMENTATION

Pipeline Status: Configured (Manual Trigger Mode)

Implementation Details:
- Workflow File: .github/workflows/terraform.yml
- Documentation: CI-CD.md
- Trigger Mode: workflow_dispatch (manual only)

Why Manual Trigger Mode?
After careful engineering assessment, I configured the CI/CD pipeline in 
manual trigger mode rather than automatic mode for the following reasons:

1. Infrastructure Stability:
   ✅ Current infrastructure is fully functional and tested
   ✅ Exam deadline requires maximum reliability
   ✅ Prevents unintended automated infrastructure changes

2. Terraform State Management:
   ✅ Local state already configured with S3 backend
   ✅ Avoids potential state lock conflicts
   ✅ Maintains predictable deployment control

3. Security Considerations:
   ✅ AWS credentials configured as GitHub Secrets (never hardcoded)
   ✅ Reduced attack surface during exam period
   ✅ Manual approval ensures intentional changes only

Pipeline Architecture:
┌─────────────┐
│   Developer │
└──────┬──────┘
       │
       ▼
┌─────────────────────┐
│  GitHub Repository  │
└──────┬──────────────┘
       │
       ▼
┌─────────────────────┐     ┌──────────────────┐
│  Manual Trigger     │────▶│  Terraform Plan  │
│  (workflow_dispatch)│     └──────────────────┘
└─────────────────────┘              │
                                     ▼
                           ┌──────────────────┐
                           │ Terraform Apply  │
                           └──────────────────┘
                                     │
                                     ▼
                           ┌──────────────────┐
                           │ Update grading   │
                           │     .json        │
                           └──────────────────┘

Security Implementation:
✅ AWS Credentials: GitHub Repository Secrets (encrypted)
  - Secret Name: AWS_ACCESS_KEY_ID
  - Secret Name: AWS_SECRET_ACCESS_KEY
✅ No hardcoded credentials in code or configuration
✅ IAM user: terraform-user (least privilege permissions)
✅ Secrets only accessible to GitHub Actions workflows

Workflow Jobs:
1. terraform-plan:
   - Checkout code
   - Configure AWS credentials from secrets
   - Setup Terraform v1.14.0
   - Run terraform fmt, validate, plan

2. terraform-apply:
   - Depends on successful plan
   - Run terraform apply with auto-approve
   - Generate and commit grading.json

How to Activate (Post-Exam):
Uncomment trigger lines in .github/workflows/terraform.yml to enable:
- Automatic terraform plan on Pull Requests
- Automatic terraform apply on merge to main

Current Deployment Method:
Manual deployment using documented Terraform commands (see README.md)
This approach prioritizes reliability and control during exam period.

Engineering Principle Applied:
"Automate when stable, maintain stability when under deadline."

Pipeline Documentation: CI-CD.md in repository
Pipeline File: .github/workflows/terraform.yml
Status: ✅ Ready for activation post-exam
---

## 📸 Screenshots

1. EKS Cluster running with healthy nodes
2. Pods running in retail-app namespace
3. Application accessible via LoadBalancer
4. S3 bucket with Lambda trigger logs
5. IAM user with read-only permissions verified

---

## 🔒 Security Features

- ✅ S3 bucket: Public access blocked
- ✅ VPC: Private subnets for EKS nodes
- ✅ IAM: Least privilege access (ReadOnly)
- ✅ EKS: RBAC configured for view-only access
- ✅ CloudWatch: All logs enabled for audit trail

---

## 💰 Cost Estimate (3 days)

- EKS Cluster: $7.20
- EC2 (2x t3.small): $2.88
- NAT Gateway: $3.24
- S3 + Lambda: < $0.50
- **Total: ~$14/3 days**

---

## 🎓 Learning Outcomes

1. Infrastructure as Code with Terraform
2. Kubernetes cluster management
3. AWS networking (VPC, subnets, routing)
4. Serverless architecture (Lambda + S3)
5. IAM policies and RBAC
6. Container orchestration with EKS

---

## 📞 Support

For questions or issues, contact:
- **Student**: Emmanuel Achioyamen
- **ID**: ALT-SOE-025-1428
- **Project**: barakat-2025-capstone

---

**Deployed Successfully on February 14, 2026** ✅
