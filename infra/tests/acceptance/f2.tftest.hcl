mock_provider "aws" {}

run "f2_configura_lambda_orders_api" {
  command = plan

  module {
    source = "./modules/orders_backend"
  }

  variables {
    environment                  = "test"
    orders_table_name            = "orders-test"
    lambda_execution_role_arn    = "arn:aws:iam::123456789012:role/orders-api-test"
    lambda_function_name         = "orders-api-test"
    lambda_runtime               = "nodejs20.x"
    lambda_handler               = "index.handler"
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
    condition     = aws_lambda_function.orders_api.runtime == "nodejs20.x"
    error_message = "La función debe usar el runtime nodejs20.x."
  }

  assert {
    condition     = aws_lambda_function.orders_api.handler == "index.handler"
    error_message = "La función debe usar el handler index.handler."
  }

  assert {
    condition     = aws_lambda_function.orders_api.role == "arn:aws:iam::123456789012:role/orders-api-test"
    error_message = "La función debe asumir el rol de ejecución configurado."
  }

  assert {
    condition     = aws_lambda_function.orders_api.s3_bucket == "pragma-mobile-orders-test-artifacts"
    error_message = "La función debe obtener su artefacto del bucket configurado."
  }

  assert {
    condition     = aws_lambda_function.orders_api.s3_key == "orders-api/orders-api.zip"
    error_message = "La función debe referenciar la clave de artefacto configurada."
  }

  assert {
    condition     = aws_lambda_function.orders_api.timeout == 10
    error_message = "La función debe conservar el timeout de 10 segundos."
  }

  assert {
    condition     = aws_lambda_function.orders_api.memory_size == 512
    error_message = "La función debe conservar los 512 MB de memoria configurados."
  }

  assert {
    condition     = aws_lambda_function.orders_api.environment[0].variables["ORDERS_TABLE"] == "orders-test"
    error_message = "La función debe recibir el nombre de la tabla en ORDERS_TABLE."
  }
}

run "f2_falla_con_runtime_o_timeout_invalido" {
  command = plan

  module {
    source = "./modules/orders_backend"
  }

  variables {
    environment                  = "test"
    lambda_runtime               = "nodejs16.x"
    orders_lambda_function_name  = "orders-api-test"
    orders_api_execution_arn     = "arn:aws:execute-api:us-east-1:123456789012:abc123def/test/POST/orders"
    orders_lambda_invoke_arn     = "arn:aws:lambda:us-east-1:123456789012:function:orders-api-test"
    cors_allowed_origins         = ["https://app.example.com"]
    cors_allow_credentials       = false
    orders_api_id                = "abc123def"
    latency_threshold_ms         = 1500
    latency_period_seconds       = 60
  }

  expect_failures = [var.lambda_runtime]
}

run "f2_falla_con_timeout_fuera_de_rango" {
  command = plan

  module {
    source = "./modules/orders_backend"
  }

  variables {
    environment                  = "test"
    lambda_timeout_seconds       = 0
    orders_lambda_function_name  = "orders-api-test"
    orders_api_execution_arn     = "arn:aws:execute-api:us-east-1:123456789012:abc123def/test/POST/orders"
    orders_lambda_invoke_arn     = "arn:aws:lambda:us-east-1:123456789012:function:orders-api-test"
    cors_allowed_origins         = ["https://app.example.com"]
    cors_allow_credentials       = false
    orders_api_id                = "abc123def"
    latency_threshold_ms         = 1500
    latency_period_seconds       = 60
  }

  expect_failures = [var.lambda_timeout_seconds]
}

run "f2_api_http_enruta_post_orders" {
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
    condition     = aws_apigatewayv2_api.orders.protocol_type == "HTTP"
    error_message = "La API debe ser de protocolo HTTP."
  }

  assert {
    condition     = aws_apigatewayv2_api.orders.route_key == "POST /orders"
    error_message = "La API debe exponer la ruta POST /orders."
  }

  assert {
    condition     = aws_apigatewayv2_api.orders.target == "arn:aws:lambda:us-east-1:123456789012:function:orders-api-test"
    error_message = "La ruta debe dirigir las solicitudes al ARN de invocación configurado."
  }

  assert {
    condition     = length(aws_apigatewayv2_api.orders.cors_configuration) == 1
    error_message = "La API debe declarar una configuración CORS explícita."
  }

  assert {
    condition     = contains(aws_apigatewayv2_api.orders.cors_configuration[0].allow_origins, "https://app.example.com")
    error_message = "CORS debe limitarse al origen configurado."
  }

  assert {
    condition     = contains(aws_apigatewayv2_api.orders.cors_configuration[0].allow_methods, "POST")
    error_message = "CORS debe permitir el método POST utilizado por la operación de pedidos."
  }

  assert {
    condition     = aws_apigatewayv2_api.orders.cors_configuration[0].allow_credentials == false
    error_message = "CORS no debe habilitar credenciales para el origen de pruebas."
  }
}

run "f2_falla_con_cors_inseguro" {
  command = plan

  module {
    source = "./modules/orders_backend"
  }

  variables {
    environment                  = "test"
    orders_lambda_function_name  = "orders-api-test"
    orders_api_execution_arn     = "arn:aws:execute-api:us-east-1:123456789012:abc123def/test/POST/orders"
    orders_lambda_invoke_arn     = "arn:aws:lambda:us-east-1:123456789012:function:orders-api-test"
    cors_allowed_origins         = ["*"]
    cors_allow_credentials       = true
    orders_api_id                = "abc123def"
    latency_threshold_ms         = 1500
    latency_period_seconds       = 60
  }

  expect_failures = [aws_apigatewayv2_api.orders]
}

run "f2_permiso_limita_invocacion_a_la_api" {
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
    condition     = aws_lambda_permission.orders_api_gateway.action == "lambda:InvokeFunction"
    error_message = "El permiso debe conceder únicamente lambda:InvokeFunction."
  }

  assert {
    condition     = aws_lambda_permission.orders_api_gateway.function_name == "orders-api-test"
    error_message = "El permiso debe aplicarse a la función de pedidos configurada."
  }

  assert {
    condition     = aws_lambda_permission.orders_api_gateway.principal == "apigateway.amazonaws.com"
    error_message = "Solo el servicio API Gateway debe poder invocar la función."
  }

  assert {
    condition     = aws_lambda_permission.orders_api_gateway.source_arn == "arn:aws:execute-api:us-east-1:123456789012:abc123def/test/POST/orders"
    error_message = "El permiso debe quedar acotado al ARN de ejecución de la API suministrado."
  }
}

run "f2_falla_con_source_arn_comodin" {
  command = plan

  module {
    source = "./modules/orders_backend"
  }

  variables {
    environment                  = "test"
    orders_lambda_function_name  = "orders-api-test"
    orders_api_execution_arn     = "*"
    orders_lambda_invoke_arn     = "arn:aws:lambda:us-east-1:123456789012:function:orders-api-test"
    cors_allowed_origins         = ["https://app.example.com"]
    cors_allow_credentials       = false
    orders_api_id                = "abc123def"
    latency_threshold_ms         = 1500
    latency_period_seconds       = 60
  }

  expect_failures = [aws_lambda_permission.orders_api_gateway]
}