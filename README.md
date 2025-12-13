# Multi-Cloud Storage Transfer: AWS S3 to Google Cloud Storage

![Architecture Diagram](diagrams/architecture-diagram.png)

## Project Overview

This project demonstrates how to set up a multi-cloud storage backup system connecting AWS S3 with Google Cloud Storage (GCS) using GCP's Storage Transfer Service. Implementation time: approximately 40 minutes.

## Architecture

The project uses:
- AWS S3 as data source
- GCP Storage Transfer Service as orchestrator
- IAM Role with Identity Federation for secure authentication
- GCS Bucket as destination


## Implementation Steps

### 1. Configure AWS S3
```bash
# Create S3 bucket
aws s3 mb s3://your-multicloud-backup-bucket --region us-east-1

# Upload sample files
aws s3 cp sample-files/ s3://your-multicloud-backup-bucket/ --recursive
```

### 2. Create IAM Role with Trust Policy

The custom IAM role allows GCP to temporarily access AWS without permanent credentials.
```bash
# Create the role
aws iam create-role \
    --role-name GCPStorageTransferRole \
    --assume-role-policy-document file://config/iam-role-policy.json
```

### 3. Configure GCP Storage Transfer Service

1. Create destination GCS bucket
2. Configure Storage Transfer Service
3. Select transfer type (Batch or Event-driven)
4. Specify AWS credentials (using the IAM role)

### 4. Execute Transfer

- **Batch Transfer:** For one-time or scheduled migrations
- **Event-driven Transfer:** For real-time synchronization

### 5. Verify Transfer

Check status in GCP Console:
- Storage Transfer Service > Jobs
- Status: "Completed successfully"

## Key Benefits

- **Improved redundancy:** Data backed up across multiple providers
- **Cost optimization:** Leverage competitive pricing
- **Increased reliability:** Reduced single points of failure
- **Flexibility:** Avoid vendor lock-in

## Security Features

- Identity Federation for temporary credentials
- IAM policies following least privilege principle
- No permanent credentials stored
- Service-specific trust policies

## Lessons Learned

1. Identity federation is more secure than permanent access keys
2. Custom IAM roles enable granular, specific permissions
3. Storage Transfer Service simplifies complex cross-cloud transfers
4. Manifest files provide selective control over file transfers


## Author

**Diego Losada**  
NextWork Student | Cloud Engineering
