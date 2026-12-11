# Salidas del root module por entorno.
#
# Exponen el endpoint HTTP y los identificadores de Lambda y DynamoDB que el
# cliente móvil y los pipelines necesitan para el cableado.
#
# El módulo orders_backend expone estos atributos en su interfaz pública, por lo
# que el root module los referencia directamente. Si alguno dejara de existir,
# terraform validate falla de inmediato y señala el atributo faltante.

output "orders_api_endpoint" {
  description = "Endpoint HTTPS del API de órdenes."
  value       = module.orders_backend.orders_api_endpoint
}

output "orders_api_function_name" {
  description = "Nombre de la función Lambda que atiende el API de órdenes."
  value       = module.orders_backend.orders_api_function_name
}

output "orders_api_function_arn" {
  description = "ARN de la función Lambda que atiende el API de órdenes."
  value       = module.orders_backend.orders_api_function_arn
}

output "orders_table_name" {
  description = "Nombre de la tabla DynamoDB donde se persisten las órdenes."
  value       = module.orders_backend.orders_table_name
}

output "orders_table_arn" {
  description = "ARN de la tabla DynamoDB donde se persisten las órdenes."
  value       = module.orders_backend.orders_table_arn
}