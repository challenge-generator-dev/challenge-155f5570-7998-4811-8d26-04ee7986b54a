# Estas entradas completan el contrato de la pieza: permiten inyectar el destino
# de la integracion y ejercitar la politica CORS sin credenciales reales.
variable "orders_lambda_invoke_arn" {
  description = "ARN de la funcion o de la integracion de invocacion Lambda que recibe el trafico de POST /orders."
  type        = string
  default     = "arn:aws:lambda:us-east-1:000000000000:function:pragma-mobile-orders-test-orders-api"
  nullable    = false
}

variable "cors_allowed_origins" {
  description = "Origenes autorizados para invocar la API desde clientes web. El valor por defecto es un origen HTTPS de pruebas."
  type        = list(string)
  default     = ["https://app.example.com"]
  nullable    = false

  validation {
    condition = (
      length(var.cors_allowed_origins) > 0 &&
      alltrue([for origin in var.cors_allowed_origins : origin == "*" || can(regex("^https?://[^/]+$", origin))])
    )
    error_message = "cors_allowed_origins debe contener al menos un origen valido: '*' o una URL HTTP/HTTPS sin ruta."
  }
}

variable "cors_allow_credentials" {
  description = "Indica si el navegador puede enviar credenciales en solicitudes CORS. Nunca se combina con el origen comodin."
  type        = bool
  default     = false
  nullable    = false
}

# La creacion rapida declara la integracion Lambda, la ruta POST /orders y el
# stage predeterminado de ejecucion sin exponer ningun endpoint adicional.
# TODO(reto): implementa este bloque
# resource "aws_apigatewayv2_api" "orders" {
# }

resource "aws_apigatewayv2_stage" "orders" {
  api_id = null # TODO(reto): aws_apigatewayv2_api.orders.id
  name        = var.api_stage_name
  auto_deploy = true

  tags = merge(var.tags, {
    Project     = var.project_name
    Environment = var.environment
    Component   = "orders-http-api"
  })
}