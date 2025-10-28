resource "aws_kms_key" "main" {
  description             = "KMS key for S3 and DynamoDB encryption"
  deletion_window_in_days = 7
}

resource "aws_kms_alias" "main" {
  name          = "alias/localstack-secure-key"
  target_key_id = aws_kms_key.main.key_id
}
