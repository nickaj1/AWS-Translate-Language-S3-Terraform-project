// Terraform IAM roles and policies for AWS Translate/S3 project


resource "aws_iam_role" "lambda_translate_role" {
  name = "lambda_translate_execution_role"
  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
EOF
}

resource "aws_iam_policy" "lambda_translate_policy" {
  name        = "lambda_translate_policy"
  description = "Allow Lambda to access S3 buckets and AWS Translate"
  policy      = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:GetObject",
        "s3:PutObject",
        "s3:ListBucket"
      ],
      "Resource": [
        "arn:aws:s3:::request-bucket-boanic15/*",
        "arn:aws:s3:::response-bucket-nicboanic144/*",
        "arn:aws:s3:::request-bucket-boanic15",
        "arn:aws:s3:::response-bucket-nicboanic144"
      ]
    },
    {
      "Effect": "Allow",
      "Action": [
        "translate:TranslateText"
      ],
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "arn:aws:logs:*:*:*"
    }
  ]
}
EOF
}

resource "aws_iam_role_policy_attachment" "lambda_translate_attach" {
  role       = aws_iam_role.lambda_translate_role.name
  policy_arn = aws_iam_policy.lambda_translate_policy.arn
}
