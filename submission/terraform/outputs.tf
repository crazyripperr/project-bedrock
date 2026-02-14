# REQUIRED outputs for grading.json
output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "region" {
  description = "AWS region"
  value       = var.region
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "assets_bucket_name" {
  description = "S3 assets bucket"
  value       = aws_s3_bucket.assets.id
}

output "lambda_function_name" {
  description = "Lambda function"
  value       = aws_lambda_function.asset_processor.function_name
}
