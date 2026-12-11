# Módulo raíz del entorno: compone orders_backend y propaga las variables del root.
module "orders_backend" {
  source = "./modules/orders_backend"

  project_name                            = var.project_name
  environment                             = var.environment
  tags                                    = var.tags
  orders_table_name                       = var.orders_table_name
  orders_table_hash_key                   = var.orders_table_hash_key
  orders_table_billing_mode               = var.orders_table_billing_mode
  enable_point_in_time_recovery           = var.enable_point_in_time_recovery
  enable_orders_table_deletion_protection = var.enable_orders_table_deletion_protection
  artifact_bucket_name                    = var.artifact_bucket_name
  artifact_bucket_force_destroy           = var.artifact_bucket_force_destroy
  lambda_artifact_key                     = var.lambda_artifact_key
  lambda_artifact_object_version          = var.lambda_artifact_object_version
  lambda_execution_role_arn               = var.lambda_execution_role_arn
  lambda_function_name                    = var.lambda_function_name
  lambda_runtime                          = var.lambda_runtime
  lambda_handler                          = var.lambda_handler
  lambda_memory_size                      = var.lambda_memory_size
  lambda_timeout_seconds                  = var.lambda_timeout_seconds
  lambda_log_retention_days               = var.lambda_log_retention_days
  lambda_environment_variables            = var.lambda_environment_variables
  api_name                                = var.api_name
  api_stage_name                          = var.api_stage_name
  api_cors_allowed_origins                = var.api_cors_allowed_origins
  api_cors_allow_credentials              = var.api_cors_allow_credentials
  latency_alarm_threshold_ms              = var.latency_alarm_threshold_ms
  latency_alarm_evaluation_periods        = var.latency_alarm_evaluation_periods
  latency_alarm_period_seconds            = var.latency_alarm_period_seconds
  alarm_sns_topic_arn                     = var.alarm_sns_topic_arn
}