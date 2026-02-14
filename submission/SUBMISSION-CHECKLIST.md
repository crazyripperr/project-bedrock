# Project Bedrock - Submission Checklist

## ✅ Required Deliverables

### 1. Infrastructure ✅
- [x] EKS cluster created (project-bedrock-cluster)
- [x] VPC with correct naming (project-bedrock-vpc)
- [x] S3 bucket (bedrock-assets-alt-soe-025-1428)
- [x] Lambda function (bedrock-asset-processor)
- [x] CloudWatch logging enabled (all 5 types)

### 2. Application ✅
- [x] Retail app deployed in retail-app namespace
- [x] All pods running (ui, catalog)
- [x] LoadBalancer accessible
- [x] Application URL works in browser

### 3. IAM User ✅
- [x] User created: bedrock-dev-view
- [x] AWS Console access: ReadOnlyAccess
- [x] Kubernetes access: view-only RBAC
- [x] Verified: can get pods, cannot delete pods

### 4. Testing ✅
- [x] S3 upload triggers Lambda
- [x] Lambda logs to CloudWatch
- [x] Application accessible via URL
- [x] IAM permissions verified

### 5. Documentation ✅
- [x] README.md created
- [x] ARCHITECTURE.md created
- [x] grading.json generated
- [x] Screenshots captured

## 📸 Required Screenshots

1. ✅ EKS cluster status (AWS Console)
2. ✅ Running pods: `kubectl get pods -n retail-app`
3. ✅ Application in browser
4. ✅ Lambda CloudWatch logs showing S3 trigger
5. ✅ IAM user permissions (get works, delete fails)

## 📁 Files to Submit
```
project-bedrock/
├── README.md ✅
├── ARCHITECTURE.md ✅
├── grading-complete.json ✅
├── iam-user-details.txt ✅
├── deployment-info.txt ✅
├── screenshots/ (folder with 5+ screenshots)
└── terraform/ (all .tf files)
```

## 🔗 Information to Include

- **Student Name**: Emmanuel Achioyamen
- **Student ID**: ALT-SOE-025-1428
- **Cluster Name**: project-bedrock-cluster
- **Region**: us-east-1
- **Application URL**: http://a91e722ce69b648b4a09dce0d9411e28-95529893.us-east-1.elb.amazonaws.com
- **S3 Bucket**: bedrock-assets-alt-soe-025-1428
- **Lambda Function**: bedrock-asset-processor
- **IAM User**: bedrock-dev-view

---

**ALL REQUIREMENTS MET** ✅  
**READY FOR SUBMISSION** 🎓
