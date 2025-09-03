# AWS Translate + S3 Serverless Translation Pipeline

## Overview
This project provisions a serverless translation pipeline using AWS S3, Lambda, and Translate, managed by Terraform. Translation requests are uploaded as JSON files to S3, automatically processed by Lambda, and results are stored in a response bucket.

## Infrastructure (Terraform)
- Two S3 buckets: `request-bucket` (input), `response-bucket` (output)
- IAM role/policy for Lambda with S3 and Translate access
- Lambda function triggered by S3 events
- Lifecycle policies for cost control

## Lambda Function
- Reads JSON from `request-bucket`
- Translates text blocks using AWS Translate
- Writes translated JSON to `response-bucket`

## Sample Input
See `sample_data/sample_request.json`:
```
{
  "source_language": "en",
  "target_language": "es",
  "texts": [
    "Hello, how are you?",
    "This is a test of AWS Translate."
  ]
}
```

## Usage
1. Deploy infrastructure with Terraform
2. Zip and upload `lambda/lambda_function.py` as Lambda deployment package
3. Upload a JSON file to `request-bucket`
4. Translated output appears in `response-bucket`

## Troubleshooting
- Check IAM permissions for Lambda
- Review CloudWatch logs for Lambda errors
- Ensure bucket names match Terraform outputs

## Free Tier Compliance
- S3, Lambda, Translate usage within AWS Free Tier limits
