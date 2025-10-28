output "uploads_bucket" {
  value = aws_s3_bucket.uploads.bucket
}
output "files_table" {
  value = aws_dynamodb_table.files.name
}
output "state_machine_arn" {
  value = aws_sfn_state_machine.tracker.arn
}
output "sns_topic_arn" {
  value = aws_sns_topic.security_alerts.arn
}
