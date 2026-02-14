#!/bin/bash
set -e

BUCKET="bedrock-terraform-alt-soe-025-1428"
TABLE="bedrock-terraform-locks"
REGION="us-east-1"

echo "🪣 Creating S3 backend bucket..."
aws s3 mb s3://$BUCKET --region $REGION 2>/dev/null || echo "✓ Bucket exists"

echo "🔒 Enabling versioning..."
aws s3api put-bucket-versioning \
  --bucket $BUCKET \
  --versioning-configuration Status=Enabled

echo "📊 Creating DynamoDB lock table..."
aws dynamodb create-table \
  --table-name $TABLE \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region $REGION 2>/dev/null || echo "✓ Table exists"

echo "✅ Backend ready!"
