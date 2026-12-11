# Variables del módulo raíz para el entorno de pruebas del backend de pedidos.
# Los valores predeterminados son sintéticos: no contienen credenciales, secretos
# ni identificadores de cuentas reales. Los recursos compartidos deben sustituirse
# antes de ejecutar un despliegue fuera del entorno de pruebas.

# -----------------------------------------------------------------------------
# Identidad del despliegue y etiquetado
# -----------------------------------------------------------------------------

variable "project_name" {
  description = "Nombre corto del proyecto utilizado como prefijo en los nombres y etiquetas de los recursos."
  type        = string
  default     = "pragma-mobile-orders"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,38}[a-z0-9]$", var.project_name))
    error_message = "project_name debe comenzar con una letra, terminar con una letra o número y contener entre 4 y 40 caracteres minúsculos, números o guiones."
  }
}

variable "environment" {
  description = "Entorno de despliegue. El valor predeterminado corresponde al entorno efímero de pruebas del reto."
  type        = string
  default     = "test"
  nullable    = false

  validation {
    condition     = contains(["dev", "test", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de los valores permitidos: dev, test, staging o prod."
  }
}

variable "tags" {
  description = "Etiquetas adicionales que se combinan con las etiquetas obligatorias Project y Environment."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition     = alltrue([for key, value in var.tags : length(trimspace(key)) > 0 && length(trimspace(value)) > 0])
    error_message = "Las claves y los valores de tags no pueden estar vacíos."
  }
}

# -----------------------------------------------------------------------------
# Persistencia de pedidos
# -----------------------------------------------------------------------------

variable "orders_table_name" {
  description = "Nombre de la tabla DynamoDB que almacena los pedidos del entorno de pruebas."
  type        = string
  default     = "pragma-mobile-orders-test-orders"
  nullable    = false

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]{3,255}$", var.orders_table_name))
    error_message = "orders_table_name debe tener entre 3 y 255 caracteres y solo puede contener letras, números, puntos, guiones y guiones bajos."
  }
}

variable "orders_table_hash_key" {
  description = "Atributo utilizado como clave de partición. El contrato del backend identifica cada pedido mediante orderId."
  type        = string
  default     = "orderId"
  nullable    = false

  validation {
    condition     = length(trimspace(var.orders_table_hash_key)) > 0 && length(var.orders_table_hash_key) <= 255
    error_message = "orders_table_hash_key no puede estar vacío ni superar los 255 caracteres."
  }
}

variable "orders_table_billing_mode" {
  description = "Modo de facturación de DynamoDB. PAY_PER_REQUEST evita aprovisionar capacidad fija en el entorno de pruebas."
  type        = string
  default     = "PAY_PER_REQUEST"
  nullable    = false

  validation {
    condition     = contains(["PAY_PER_REQUEST", "PROVISIONED"], var.orders_table_billing_mode)
    error_message = "orders_table_billing_mode debe ser PAY_PER_REQUEST o PROVISIONED."
  }
}

variable "enable_point_in_time_recovery" {
  description = "Habilita la recuperación a un punto en el tiempo para proteger los pedidos almacenados."
  type        = bool
  default     = true
  nullable    = false
}

variable "enable_orders_table_deletion_protection" {
  description = "Protege la tabla contra borrados accidentales. Se deshabilita únicamente para permitir destruir el entorno efímero."
  type        = bool
  default     = false
  nullable    = false
}

# -----------------------------------------------------------------------------
# Artefacto de despliegue
# -----------------------------------------------------------------------------

variable "artifact_bucket_name" {
  description = "Nombre del bucket S3 privado de artefactos. Debe ser globalmente único y sustituirse antes de un despliegue real."
  type        = string
  default     = "pragma-mobile-orders-test-artifacts"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.artifact_bucket_name))
    error_message = "artifact_bucket_name debe cumplir la sintaxis DNS de S3: entre 3 y 63 caracteres, minúsculas, números, puntos y guiones."
  }
}

variable "artifact_bucket_force_destroy" {
  description = "Permite eliminar el bucket con objetos. Debe permanecer deshabilitado salvo en entornos temporales controlados."
  type        = bool
  default     = false
  nullable    = false
}

variable "lambda_artifact_key" {
  description = "Clave del objeto S3 que contiene el paquete ZIP con el código de la API de pedidos."
  type        = string
  default     = "orders-api/orders-api.zip"
  nullable    = false

  validation {
    condition     = length(trimspace(var.lambda_artifact_key)) > 0 && length(var.lambda_artifact_key) <= 1024
    error_message = "lambda_artifact_key no puede estar vacío ni superar los 1024 caracteres."
  }
}

variable "lambda_artifact_object_version" {
  description = "Versión concreta del artefacto en S3. Si es null se utiliza la versión actual del objeto."
  type        = string
  default     = null

  validation {
    condition     = var.lambda_artifact_object_version == null || length(trimspace(var.lambda_artifact_object_version)) > 0
    error_message = "lambda_artifact_object_version debe ser null o contener un identificador de versión no vacío."
  }
}

# -----------------------------------------------------------------------------
# Cómputo serverless
# -----------------------------------------------------------------------------

variable "lambda_execution_role_arn" {
  description = "ARN del rol de ejecución existente. El valor predeterminado es sintético y debe sustituirse para un despliegue real."
  type        = string
  default     = "arn:aws:iam::000000000000:role/pragma-mobile-orders-test-lambda"
  nullable    = false

  validation {
    condition     = can(regex("^arn:aws[a-z-]*:iam::[0-9]{12}:role/[A-Za-z0-9+=,.@_/-]+$", var.lambda_execution_role_arn))
    error_message = "lambda_execution_role_arn debe ser un ARN válido de un rol IAM; no se admiten nombres de rol ni comodines."
  }
}

variable "lambda_function_name" {
  description = "Nombre de la función Lambda que procesa las solicitudes POST /orders."
  type        = string
  default     = "pragma-mobile-orders-test-orders-api"
  nullable    = false

  validation {
    condition     = can(regex("^[A-Za-z0-9-_]{1,64}$", var.lambda_function_name))
    error_message = "lambda_function_name debe tener entre 1 y 64 caracteres y solo puede contener letras, números, guiones y guiones bajos."
  }
}

variable "lambda_runtime" {
  description = "Runtime administrado de AWS Lambda compatible con el artefacto del backend."
  type        = string
  default     = "nodejs20.x"
  nullable    = false

  validation {
    condition     = contains(["nodejs18.x", "nodejs20.x", "nodejs22.x"], var.lambda_runtime)
    error_message = "lambda_runtime debe ser un runtime de Node.js compatible y soportado por el proveedor configurado."
  }
}

variable "lambda_handler" {
  description = "Punto de entrada del artefacto, expresado como archivo y función exportada."
  type        = string
  default     = "index.handler"
  nullable    = false

  validation {
    condition     = can(regex("^[A-Za-z0-9_./-]+\\.[A-Za-z0-9_]+$", var.lambda_handler))
    error_message = "lambda_handler debe tener el formato archivo.funcion utilizando caracteres válidos."
  }
}

variable "lambda_memory_size" {
  description = "Memoria en MiB asignada a la función. También determina proporcionalmente la CPU disponible."
  type        = number
  default     = 256
  nullable    = false

  validation {
    condition     = var.lambda_memory_size >= 128 && var.lambda_memory_size <= 10240 && floor(var.lambda_memory_size) == var.lambda_memory_size
    error_message = "lambda_memory_size debe ser un número entero entre 128 y 10240 MiB."
  }
}

variable "lambda_timeout_seconds" {
  description = "Tiempo máximo de ejecución de una solicitud de pedidos para evitar invocaciones colgadas."
  type        = number
  default     = 10
  nullable    = false

  validation {
    condition     = var.lambda_timeout_seconds >= 1 && var.lambda_timeout_seconds <= 900 && floor(var.lambda_timeout_seconds) == var.lambda_timeout_seconds
    error_message = "lambda_timeout_seconds debe ser un número entero entre 1 y 900 segundos."
  }
}

variable "lambda_log_retention_days" {
  description = "Días de retención de los registros estructurados emitidos por la función en CloudWatch Logs."
  type        = number
  default     = 7
  nullable    = false

  validation {
    condition     = contains([1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1096, 1827, 2192, 2557, 2922, 3288, 3653], var.lambda_log_retention_days)
    error_message = "lambda_log_retention_days debe corresponder a un periodo de retención admitido por CloudWatch Logs."
  }
}

variable "lambda_environment_variables" {
  description = "Variables de entorno no sensibles adicionales. El nombre de la tabla y el entorno se inyectan desde el módulo."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition     = alltrue([for key in keys(var.lambda_environment_variables) : can(regex("^[A-Za-z_][A-Za-z0-9_]*$", key))])
    error_message = "Cada clave de lambda_environment_variables debe ser un nombre de variable de entorno válido."
  }
}

# -----------------------------------------------------------------------------
# Exposición HTTP
# -----------------------------------------------------------------------------

variable "api_name" {
  description = "Nombre de la API HTTP que publica las operaciones del backend para la aplicación móvil."
  type        = string
  default     = "pragma-mobile-orders-test-http-api"
  nullable    = false

  validation {
    condition     = length(trimspace(var.api_name)) > 0 && length(var.api_name) <= 128
    error_message = "api_name no puede estar vacío ni superar los 128 caracteres."
  }
}

variable "api_stage_name" {
  description = "Stage de la API HTTP. El valor $default publica las rutas sin un prefijo en el endpoint."
  type        = string
  default     = "$default"
  nullable    = false

  validation {
    condition     = can(regex("^[A-Za-z0-9-_/$.]{1,128}$", var.api_stage_name))
    error_message = "api_stage_name contiene caracteres no válidos o supera los 128 caracteres permitidos."
  }
}

variable "api_cors_allowed_origins" {
  description = "Orígenes autorizados para CORS. Las aplicaciones móviles nativas no requieren CORS y la lista está vacía de forma predeterminada."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition     = alltrue([for origin in var.api_cors_allowed_origins : origin == "*" || can(regex("^https?://[^/]+$", origin))])
    error_message = "Cada origen CORS debe ser '*' o una URL HTTP/HTTPS sin ruta adicional."
  }
}

variable "api_cors_allow_credentials" {
  description = "Indica si las respuestas CORS admiten credenciales. No debe combinarse con el origen comodín."
  type        = bool
  default     = false
  nullable    = false
}

# -----------------------------------------------------------------------------
# Observabilidad y presupuesto de latencia
# -----------------------------------------------------------------------------

variable "latency_alarm_threshold_ms" {
  description = "Latencia en milisegundos por encima de la cual se activa la alarma de la API."
  type        = number
  default     = 1500
  nullable    = false

  validation {
    condition     = var.latency_alarm_threshold_ms >= 100 && var.latency_alarm_threshold_ms <= 29000 && floor(var.latency_alarm_threshold_ms) == var.latency_alarm_threshold_ms
    error_message = "latency_alarm_threshold_ms debe ser un entero entre 100 y 29000 milisegundos."
  }
}

variable "latency_alarm_evaluation_periods" {
  description = "Periodos consecutivos que deben incumplir el umbral antes de activar la alarma."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.latency_alarm_evaluation_periods >= 1 && var.latency_alarm_evaluation_periods <= 10 && floor(var.latency_alarm_evaluation_periods) == var.latency_alarm_evaluation_periods
    error_message = "latency_alarm_evaluation_periods debe ser un entero entre 1 y 10."
  }
}

variable "latency_alarm_period_seconds" {
  description = "Duración en segundos de cada periodo de evaluación de la métrica de latencia."
  type        = number
  default     = 60
  nullable    = false

  validation {
    condition     = var.latency_alarm_period_seconds >= 60 && var.latency_alarm_period_seconds <= 86400 && floor(var.latency_alarm_period_seconds / 60) == var.latency_alarm_period_seconds / 60
    error_message = "latency_alarm_period_seconds debe ser un múltiplo entero de 60 entre 60 y 86400."
  }
}

variable "alarm_sns_topic_arn" {
  description = "ARN opcional de un tema SNS existente para notificaciones. Vacío crea la alarma sin acciones."
  type        = string
  default     = ""
  nullable    = false

  validation {
    condition     = var.alarm_sns_topic_arn == "" || can(regex("^arn:aws[a-z-]*:sns:[a-z0-9-]+:[0-9]{12}:[A-Za-z0-9_-]+$", var.alarm_sns_topic_arn))
    error_message = "alarm_sns_topic_arn debe estar vacío o contener un ARN SNS válido sin comodines."
  }
}