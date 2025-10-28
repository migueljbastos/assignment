resource "aws_sns_topic" "security_alerts" {
  name = "security-alerts"
}

# (Optional) Email subscription (LocalStack won't deliver email, but it's fine for the assignment)
resource "aws_sns_topic_subscription" "security_team" {
  topic_arn = aws_sns_topic.security_alerts.arn
  protocol  = "email"
  endpoint  = "security-team@example.com"
}

# Schedule the audit lambda every 5 minutes
resource "aws_cloudwatch_event_rule" "audit_schedule" {
  name                = "security-audit-schedule"
  schedule_expression = "rate(5 minutes)"
}

resource "aws_cloudwatch_event_target" "audit_target" {
  rule      = aws_cloudwatch_event_rule.audit_schedule.name
  target_id = "security-audit"
  arn       = aws_lambda_function.security_audit.arn
}

resource "aws_lambda_permission" "allow_events_to_invoke_audit" {
  statement_id  = "AllowEventsInvokeAudit"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.security_audit.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.audit_schedule.arn
}
