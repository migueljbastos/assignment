# ASL definition with error handling and logging context passed through
locals {
  sfn_definition = jsonencode({
    Comment = "Track uploaded file in DynamoDB with error handling",
    StartAt = "WriteToDynamoDB",
    States = {
      WriteToDynamoDB = {
        Type = "Task",
        Resource = aws_lambda_function.ddb_writer.arn,
        Retry = [
          { ErrorEquals = ["Lambda.ServiceException","Lambda.AWSLambdaException","Lambda.SdkClientException"], IntervalSeconds = 2, MaxAttempts = 3, BackoffRate = 2.0 }
        ],
        Catch = [
          { ErrorEquals = ["States.ALL"], Next = "NotifyFailure" }
        ],
        End = true
      },
      NotifyFailure = {
        Type = "Fail",
        Cause = "DynamoDB write failed"
      }
    }
  })
}

resource "aws_sfn_state_machine" "tracker" {
  name     = "file-tracker"
  role_arn = aws_iam_role.sfn_role.arn
  definition = local.sfn_definition

  /*logging_configuration {
    include_execution_data = true
    level                  = "ALL"
    # LocalStack accepts this even if it doesn't persist real CW logs
    destinations = []
  }*/
}
