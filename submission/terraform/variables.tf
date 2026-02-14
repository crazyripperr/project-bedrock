variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "project-bedrock-cluster"
}

variable "vpc_name" {
  description = "VPC name"
  type        = string
  default     = "project-bedrock-vpc"
}

variable "cluster_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.30"
}

variable "namespace" {
  description = "Application namespace"
  type        = string
  default     = "retail-app"
}

variable "s3_bucket_name" {
  description = "S3 assets bucket"
  type        = string
  default     = "bedrock-assets-alt-soe-025-1428"
}

variable "lambda_function_name" {
  description = "Lambda function name"
  type        = string
  default     = "bedrock-asset-processor"
}

variable "project_tag" {
  description = "Project tag"
  type        = string
  default     = "barakat-2025-capstone"
}

variable "student_id" {
  description = "Student ID"
  type        = string
  default     = "ALT-SOE-025-1428"
}
