// Terraform AWS Lambda and S3 event trigger for translation automation


resource "aws_lambda_function" "translate_lambda" {
  function_name = "translate_lambda"
  role          = aws_iam_role.lambda_translate_role.arn
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.9"

  filename      = "../lambda/lambda_function.zip" // Path to deployment package

  source_code_hash = filebase64sha256("../lambda/lambda_function.zip")

  environment {
    variables = {
      REQUEST_BUCKET  = aws_s3_bucket.request_bucket.bucket
      RESPONSE_BUCKET = aws_s3_bucket.response_bucket.bucket
    }
  }

  timeout = 30
}

resource "aws_lambda_permission" "allow_s3_invoke" {
  statement_id  = "AllowExecutionFromS3"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.translate_lambda.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = aws_s3_bucket.request_bucket.arn
}

resource "aws_s3_bucket_notification" "request_bucket_notification" {
  bucket = aws_s3_bucket.request_bucket.id

  lambda_function {
    lambda_function_arn = aws_lambda_function.translate_lambda.arn
    events              = ["s3:ObjectCreated:Put"]
    filter_prefix       = ""
    filter_suffix       = ".json"
  }
  depends_on = [aws_lambda_permission.allow_s3_invoke]
}
