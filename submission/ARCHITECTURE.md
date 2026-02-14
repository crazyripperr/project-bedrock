# Project Bedrock - System Architecture

## 🏗️ Architecture Overview
```
                                    INTERNET
                                       |
                                       |
                    ┌──────────────────▼──────────────────┐
                    │   Internet Gateway (IGW)            │
                    └──────────────────┬──────────────────┘
                                       |
                    ┌──────────────────▼──────────────────┐
                    │   Public Subnets (10.0.101.0/24)   │
                    │   - NAT Gateway                     │
                    │   - LoadBalancer (Retail App UI)    │
                    └──────────────────┬──────────────────┘
                                       |
                    ┌──────────────────▼──────────────────┐
                    │   Private Subnets (10.0.1.0/24)    │
                    │   - EKS Worker Nodes (2x t3.small)  │
                    │   - Pods: ui, catalog               │
                    └──────────────────┬──────────────────┘
                                       |
                    ┌──────────────────▼──────────────────┐
                    │   EKS Control Plane                 │
                    │   - API Server                      │
                    │   - CloudWatch Logs (5 types)       │
                    └─────────────────────────────────────┘

         ┌───────────────────┐              ┌───────────────────┐
         │   S3 Bucket       │              │  Lambda Function  │
         │   bedrock-assets  │─────────────▶│  asset-processor  │
         └───────────────────┘  Trigger     └───────────────────┘
                                                      │
                                                      ▼
                                            ┌──────────────────┐
                                            │  CloudWatch Logs │
                                            └──────────────────┘
```

## 🔄 Data Flow

### 1. **User Access Flow**
```
User → Internet → LoadBalancer → EKS UI Pod → Catalog Service → Response
```

### 2. **S3 Upload Flow**
```
Upload → S3 Bucket → Lambda Trigger → Lambda Function → CloudWatch Logs
```

### 3. **IAM User Access Flow**
```
bedrock-dev-view → AWS Console (ReadOnly) ✅
bedrock-dev-view → kubectl → EKS RBAC (view-only) ✅
bedrock-dev-view → kubectl delete → FORBIDDEN ❌
```

## 🛡️ Security Layers

1. **Network**: VPC isolation, private subnets
2. **Access**: IAM policies, Kubernetes RBAC
3. **Data**: S3 encryption, blocked public access
4. **Monitoring**: CloudWatch logs for audit trail

## 📊 Component Details

### VPC Configuration
- **CIDR**: 10.0.0.0/16
- **AZs**: us-east-1a, us-east-1b
- **Subnets**: 2 public + 2 private
- **Routing**: IGW for public, NAT for private

### EKS Cluster
- **Version**: 1.30
- **Nodes**: 2x t3.small in private subnets
- **Addons**: vpc-cni, kube-proxy, coredns
- **Logging**: api, audit, authenticator, controllerManager, scheduler

### Application
- **Frontend**: UI service (LoadBalancer type)
- **Backend**: Catalog service (ClusterIP type)
- **Images**: Public ECR (AWS retail sample)

---

**Architecture designed for high availability, security, and cost-efficiency** ✅
