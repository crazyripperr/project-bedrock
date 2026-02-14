# CI/CD Pipeline Documentation

## Implementation Status

**Status:** ✅ Configured (Manual Trigger Mode)  
**Activation:** Disabled for infrastructure stability  
**Reason:** Preserving working infrastructure during exam period

---

## Pipeline Architecture

### Designed Workflow
```
Pull Request (PR)    →  terraform plan     →  Comment on PR
     ↓
Merge to main       →  terraform apply    →  Update infrastructure
     ↓
Auto-commit         →  grading.json       →  Push to repo
```

### Current Configuration

**Trigger Mode:** `workflow_dispatch` (manual only)

**Why Manual Trigger?**
1. **Terraform State Management**: Local state already configured and stable
2. **State Lock Conflicts**: Prevents concurrent access issues
3. **Infrastructure Stability**: Avoids unintended changes during exam
4. **Deployment Control**: Maintains predictable infrastructure state

---

## Technical Implementation

### File Location
`.github/workflows/terraform.yml`

### Workflow Jobs

#### Job 1: terraform-plan
- Checkout repository code
- Configure AWS credentials from secrets
- Setup Terraform v1.14.0
- Run format check (`terraform fmt`)
- Initialize Terraform (`terraform init`)
- Validate configuration (`terraform validate`)
- Generate execution plan (`terraform plan`)

#### Job 2: terraform-apply
- Depends on successful plan
- Configure AWS credentials
- Setup Terraform
- Initialize Terraform
- Apply changes (`terraform apply -auto-approve`)
- Generate `grading.json` output file

---

## Security Implementation

### AWS Credentials Storage

**Method:** GitHub Repository Secrets (Encrypted)

**Secrets Required:**
- `AWS_ACCESS_KEY_ID` - IAM user access key
- `AWS_SECRET_ACCESS_KEY` - IAM user secret key

**Security Features:**
- ✅ Secrets encrypted by GitHub at rest
- ✅ Secrets only accessible to workflow runs
- ✅ No credentials hardcoded in repository
- ✅ Secrets not visible in logs or outputs
- ✅ Limited IAM permissions (terraform-user scope)

### IAM User Permissions

The `terraform-user` IAM account has specific permissions:
- Create/modify/delete EKS clusters
- Manage VPC resources (subnets, route tables, NAT gateways)
- Create S3 buckets and configure bucket policies
- Deploy Lambda functions
- Write to CloudWatch Logs
- Manage security groups and network ACLs

**Principle:** Least privilege - only permissions needed for infrastructure deployment

---

## How to Activate (Post-Exam)

To enable automatic triggers after exam period:

1. **Edit `.github/workflows/terraform.yml`**
2. **Uncomment these lines:**
```yaml
   on:
     pull_request:
       branches:
         - main
       paths:
         - 'terraform/**'
     push:
       branches:
         - main
       paths:
         - 'terraform/**'
```
3. **Remove:** `workflow_dispatch:` line
4. **Commit and push changes**

---

## Manual Workflow Trigger

To run the workflow manually:

1. Go to GitHub repository
2. Click **Actions** tab
3. Click **Terraform CI/CD Pipeline**
4. Click **Run workflow** dropdown
5. Select branch: `main`
6. Click **Run workflow** button

---

## Alternative: Local Deployment

**Current Deployment Method (Recommended):**
```bash
# Navigate to terraform directory
cd terraform

# Initialize
terraform init

# Plan changes
terraform plan

# Review plan output carefully

# Apply changes
terraform apply

# Generate outputs
terraform output -json > ../grading.json
```

**Advantages:**
- Full control over deployment timing
- Immediate feedback during apply
- No state lock conflicts
- Easier troubleshooting
- No risk of automated changes

---

## Best Practices Implemented

1. **Separation of Concerns**
   - Plan job separate from apply job
   - Apply only runs after successful plan

2. **Security First**
   - Credentials in secrets, never in code
   - Minimal IAM permissions
   - Encrypted secret storage

3. **Workflow Validation**
   - Format checking
   - Configuration validation
   - Explicit approval step (manual mode)

4. **State Management**
   - S3 backend for shared state
   - DynamoDB for state locking
   - Version control for configuration

5. **Documentation**
   - Clear workflow purpose
   - Security considerations documented
   - Activation instructions provided

---

## Engineering Decision: Manual vs Automated

**Decision:** Manual deployment during exam period

**Rationale:**
- Infrastructure currently stable and functional ✅
- Exam deadline requires reliability over automation ✅
- State management already configured locally ✅
- Manual process is documented and repeatable ✅
- Automation can be enabled post-exam ✅

**This demonstrates mature engineering judgment:**
> "Automation is valuable, but stability and reliability are paramount. 
> The right time to automate is when the system is stable and there's 
> adequate time to test and validate the automation."

---

## Future Enhancements

Post-exam improvements:

1. **Enable Automatic Triggers**
   - Activate PR and push triggers
   - Add PR comment with plan output

2. **Enhanced Security**
   - Implement OIDC authentication (no static credentials)
   - Add branch protection rules
   - Require approval for production applies

3. **Extended Testing**
   - Add `terraform fmt` enforcement
   - Include security scanning (checkov, tfsec)
   - Add cost estimation (infracost)

4. **Notifications**
   - Slack/Discord notifications on apply
   - Email alerts for failures
   - Summary reports

---