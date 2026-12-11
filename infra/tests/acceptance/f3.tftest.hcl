mock_provider "aws" {}

run "f3_configura_alarma_latencia_p95" {
  command = plan

  module {
    source = "./modules/orders_backend"
  }

  variables {
    environment                  = "test"
    orders_table_name            = "orders-test"
    lambda_execution_role_arn    = "arn:aws:iam::123456789012:role/orders-api-test"
    lambda_function_name         = "orders-api-test"
    lambda_timeout_seconds       = 10
    lambda_memory_size           = 512
    lambda_artifact_key          = "orders-api/orders-api.zip"
    artifact_bucket_name         = "pragma-mobile-orders-test-artifacts"
    orders_lambda_function_name  = "orders-api-test"
    orders_api_execution_arn     = "arn:aws:execute-api:us-east-1:123456789012:abc123def/test/POST/orders"
    orders_lambda_invoke_arn     = "arn:aws:lambda:us-east-1:123456789012:function:orders-api-test"
    cors_allowed_origins         = ["https://app.example.com"]
    cors_allow_credentials       = false
    orders_api_id                = "abc123def"
    latency_threshold_ms         = 1500
    latency_period_seconds       = 60
  }

  assert {
    condition     = aws_cloudwatch_metric_alarm.orders_api_latency.namespace == "AWS/ApiGateway"
    error_message = "La alarma debe observar métricas del espacio AWS/ApiGateway."
  }

  assert {
    condition     = aws_cloudwatch_metric_alarm.orders_api_latency.metric_name == "Latency"
    error_message = "La alarma debe observar la métrica Latency."
  }

  assert {
    condition     = aws_cloudwatch_metric_alarm.orders_api_latency.extended_statistic == "p95"
    error_message = "La alarma debe calcular el percentil 95 de latencia."
  }

  assert {
    condition     = aws_cloudwatch_metric_alarm.orders_api_latency.dimensions["ApiId"] == "abc123def"
    error_message = "La métrica debe quedar asociada al identificador de la API configurado."
  }

  assert {
    condition     = aws_cloudwatch_metric_alarm.orders_api_latency.threshold == 1500
    error_message = "La alarma debe usar el umbral de 1500 milisegundos."
  }

  assert {
    condition     = aws_cloudwatch_metric_alarm.orders_api_latency.period == 60
    error_message = "La alarma debe evaluar periodos de 60 segundos."
  }

  assert {
    condition     = aws_cloudwatch_metric_alarm.orders_api_latency.evaluation_periods == 2
    error_message = "La alarma debe requerir dos periodos consecutivos de incumplimiento."
  }

  assert {
    condition     = aws_cloudwatch_metric_alarm.orders_api_latency.comparison_operator == "GreaterThanThreshold"
    error_message = "La alarma debe activarse cuando la latencia supere el umbral."
  }
}

run "f3_falla_con_umbral_no_positivo" {
  command = plan

  module {
    source = "./modules/orders_backend"
  }

  variables {
    environment                  = "test"
    orders_lambda_function_name  = "orders-api-test"
    orders_api_execution_arn     = "arn:aws:execute-api:us-east-1:123456789012:abc123def/test/POST/orders"
    orders_lambda_invoke_arn     = "arn:aws:lambda:us-east-1:123456789012:function:orders-api-test"
    cors_allowed_origins         = ["https://app.example.com"]
    cors_allow_credentials       = false
    orders_api_id                = "abc123def"
    latency_threshold_ms         = 0
    latency_period_seconds       = 60
  }

  expect_failures = [aws_cloudwatch_metric_alarm.orders_api_latency]
}