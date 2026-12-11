mock_provider "aws" {}

run "f1_crea_tabla_orders_bajo_demanda" {
  command = plan

  module {
    source = "../../modules/orders_backend"
  }

  variables {
    environment       = "test"
    orders_table_name = "orders-test"
  }

  assert {
    condition     = aws_dynamodb_table.orders.name == "orders-test"
    error_message = "La tabla debe utilizar el nombre de pedidos solicitado."
  }

  assert {
    condition     = aws_dynamodb_table.orders.hash_key == "orderId"
    error_message = "La clave de particion debe ser orderId."
  }

  assert {
    condition     = aws_dynamodb_table.orders.billing_mode == "PAY_PER_REQUEST"
    error_message = "La tabla debe operar con capacidad bajo demanda."
  }

  assert {
    condition     = aws_dynamodb_table.orders.server_side_encryption[0].enabled
    error_message = "El cifrado en reposo debe estar activado."
  }

  assert {
    condition     = aws_dynamodb_table.orders.point_in_time_recovery[0].enabled
    error_message = "La recuperacion a un punto en el tiempo debe estar activada."
  }

  assert {
    condition     = aws_dynamodb_table.orders.tags["Environment"] == "test"
    error_message = "La tabla debe conservar la etiqueta del entorno test."
  }
}

run "f1_falla_con_nombre_de_tabla_invalido" {
  command = plan

  module {
    source = "../../modules/orders_backend"
  }

  variables {
    environment       = "test"
    orders_table_name = "..."
  }

  expect_failures = [
    aws_dynamodb_table.orders,
  ]
}

run "f1_declara_bucket_de_artefactos_sin_destruccion_forzada" {
  command = plan

  module {
    source = "../../modules/orders_backend"
  }

  variables {
    environment          = "test"
    artifact_bucket_name = "pragma-mobile-orders-test-artifacts-2026"
  }

  assert {
    condition     = aws_s3_bucket.lambda_artifacts.bucket == "pragma-mobile-orders-test-artifacts-2026"
    error_message = "El bucket debe utilizar el nombre de artefactos configurado."
  }

  assert {
    condition     = aws_s3_bucket.lambda_artifacts.force_destroy == false
    error_message = "La destruccion forzada del bucket debe estar desactivada."
  }

  assert {
    condition     = aws_s3_bucket.lambda_artifacts.tags["Environment"] == "test"
    error_message = "El bucket debe conservar la etiqueta del entorno test."
  }
}

run "f1_falla_con_nombre_de_bucket_invalido" {
  command = plan

  module {
    source = "../../modules/orders_backend"
  }

  variables {
    environment          = "test"
    artifact_bucket_name = "xn--orders-artifacts"
  }

  expect_failures = [
    aws_s3_bucket.lambda_artifacts,
  ]
}