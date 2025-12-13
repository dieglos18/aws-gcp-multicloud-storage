#!/bin/bash

# Variables
BUCKET_NAME="your-multicloud-backup-bucket"
REGION="us-east-1"

# Crear bucket S3
aws s3 mb s3://$BUCKET_NAME --region $REGION

# Habilitar versionado
aws s3api put-bucket-versioning \
    --bucket $BUCKET_NAME \
    --versioning-configuration Status=Enabled

echo "S3 bucket $BUCKET_NAME created successfully!"