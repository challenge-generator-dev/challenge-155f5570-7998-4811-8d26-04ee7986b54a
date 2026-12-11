aws_region   = "us-east-1"
environment  = "dev"
project_name = "orders-backend"

orders_table_name = "orders-dev"

lambda_function_name          = "orders-api-dev"
lambda_runtime                = "python3.12"
lambda_handler                = "app.handler"
lambda_memory_size            = 256
lambda_timeout                = 10
lambda_artifacts_bucket_name  = "orders-backend-dev-lambda-artifacts"

api_name       = "orders-api-dev"
api_stage_name = "dev"

latency_alarm_threshold_ms       = 1000
latency_alarm_period_seconds     = 60
latency_alarm_evaluation_periods = 1

log_retention_in_days = 14