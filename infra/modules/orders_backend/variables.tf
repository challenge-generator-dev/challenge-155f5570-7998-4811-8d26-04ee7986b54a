# Variables del módulo orders_backend. Cada validación vive junto a la variable que protege.

variable "project_name" {
  description = "Nombre corto del proyecto. Se utiliza como prefijo en los nombres y etiquetas de los recursos del backend de pedidos."
  type        = string
  default     = "pragma-mobile-orders"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,38}[a-z0-9]$", var.project_name))
    error_message = "project_name debe comenzar con una letra, terminar con una letra o número y contener entre 4 y 40 caracteres minúsculos, números o guiones."
  }
}

variable "environment" {
  description = "Nombre del entorno de despliegue. El entorno objetivo del reto es test y el valor se propaga a los nombres y etiquetas de los recursos."
  type        = string
  default     = "test"
  nullable    = false

  validation {
    condition     = contains(["dev", "test", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de los valores permitidos: dev, test, staging o prod."
  }
}

variable "tags" {
  description = "Etiquetas adicionales que se combinan con las etiquetas obligatorias Project y Environment en todos los recursos que las admiten."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition     = alltrue([for key, value in var.tags : length(trimspace(key)) > 0 && length(trimspace(value)) > 0])
    error_message = "Las claves y los valores de tags no pueden estar vacíos."
  }
}

variable "orders_table_name" {
  description = "Nombre de la tabla DynamoDB que almacena los pedidos. El valor predeterminado está destinado exclusivamente al entorno de pruebas."
  type        = string
  default     = "pragma-mobile-orders-test-orders"
  nullable    = false

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]{3,255}$", var.orders_table_name))
    error_message = "orders_table_name debe tener entre 3 y 255 caracteres y solo puede contener letras, números, puntos, guiones y guiones bajos."
  }
}

variable "orders_table_hash_key" {
  description = "Atributo que actúa como clave de partición de la tabla de pedidos. El backend utiliza el identificador del pedido como clave primaria."
  type        = string
  default     = "orderId"
  nullable    = false

  validation {
    condition     = length(trimspace(var.orders_table_hash_key)) > 0 && length(var.orders_table_hash_key) <= 255
    error_message = "orders_table_hash_key no puede estar vacío ni superar los 255 caracteres."
  }
}

variable "orders_table_billing_mode" {
  description = "Modo de facturación de DynamoDB. PAY_PER_REQUEST mantiene el entorno de pruebas bajo demanda y evita aprovisionar capacidad fija."
  type        = string
  default     = "PAY_PER_REQUEST"
  nullable    = false

  validation {
    condition     = contains(["PAY_PER_REQUEST", "PROVISIONED"], var.orders_table_billing_mode)
    error_message = "orders_table_billing_mode debe ser PAY_PER_REQUEST o PROVISIONED."
  }
}

variable "enable_point_in_time_recovery" {
  description = "Indica si se habilita la recuperación a un punto en el tiempo para proteger los pedidos almacenados en DynamoDB."
  type        = bool
  default     = true
  nullable    = false
}

variable "enable_orders_table_deletion_protection" {
  description = "Impide el borrado accidental de la tabla de pedidos. Se mantiene deshabilitado para permitir la destrucción del entorno efímero de pruebas."
  type        = bool
  default     = false
  nullable    = false
}

variable "artifact_bucket_name" {
  description = "Nombre del bucket S3 privado que contiene los artefactos de despliegue de la función del backend. Debe sustituirse por un nombre único antes de un despliegue real."
  type        = string
  default     = "pragma-mobile-orders-test-artifacts"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.artifact_bucket_name))
    error_message = "artifact_bucket_name debe cumplir la sintaxis DNS de un bucket S3: entre 3 y 63 caracteres, minúsculas, números, puntos y guiones."
  }
}

variable "artifact_bucket_force_destroy" {
  description = "Permite destruir el bucket aunque contenga versiones de artefactos. Solo debe habilitarse en entornos temporales y nunca en producción."
  type        = bool
  default     = false
  nullable    = false
}

variable "lambda_artifact_key" {
  description = "Clave del objeto S3 que contiene el paquete ZIP con el código de la función que expone la API de pedidos."
  type        = string
  default     = "orders-api/orders-api.zip"
  nullable    = false

  validation {
    condition     = length(trimspace(var.lambda_artifact_key)) > 0 && length(var.lambda_artifact_key) <= 1024
    error_message = "lambda_artifact_key no puede estar vacío ni superar los 1024 caracteres."
  }
}

variable "lambda_artifact_object_version" {
  description = "Versión concreta del artefacto en S3. Si se omite, Lambda utiliza la versión actual del objeto; fijarla permite despliegues reproducibles."
  type        = string
  default     = null

  # try() evita evaluar trimspace() sobre null: si el valor es null, la condición cae en la comparación con null.
  validation {
    condition     = try(length(trimspace(var.lambda_artifact_object_version)) > 0, var.lambda_artifact_object_version == null)
    error_message = "lambda_artifact_object_version debe ser null o contener un identificador de versión no vacío."
  }
}

variable "lambda_execution_role_arn" {
  description = "ARN del rol de ejecución existente que la función asume para escribir registros y acceder a la tabla. El valor predeterminado es sintético y debe sustituirse para un despliegue real."
  type        = string
  default     = "arn:aws:iam::000000000000:role/pragma-mobile-orders-test-lambda"
  nullable    = false

  validation {
    condition     = can(regex("^arn:aws[a-z-]*:iam::[0-9]{12}:role/[A-Za-z0-9+=,.@_/-]+$", var.lambda_execution_role_arn))
    error_message = "lambda_execution_role_arn debe ser un ARN válido de un rol IAM; no se admiten nombres de rol ni comodines."
  }
}

variable "lambda_function_name" {
  description = "Nombre de la función Lambda que recibe las solicitudes POST /orders y consulta o persiste los pedidos."
  type        = string
  default     = "pragma-mobile-orders-test-orders-api"
  nullable    = false

  validation {
    condition     = can(regex("^[A-Za-z0-9-_]{1,64}$", var.lambda_function_name))
    error_message = "lambda_function_name debe tener entre 1 y 64 caracteres y solo puede contener letras, números, guiones y guiones bajos."
  }
}

variable "lambda_runtime" {
  description = "Runtime administrado de AWS Lambda en el que se ejecuta el artefacto del backend de pedidos."
  type        = string
  default     = "nodejs20.x"
  nullable    = false

  validation {
    condition     = contains(["nodejs18.x", "nodejs20.x", "nodejs22.x"], var.lambda_runtime)
    error_message = "lambda_runtime debe ser un runtime de Node.js compatible y soportado por el proveedor configurado."
  }
}

variable "lambda_handler" {
  description = "Punto de entrada del artefacto, expresado como archivo y función exportada que procesa los eventos de API Gateway."
  type        = string
  default     = "index.handler"
  nullable    = false

  validation {
    condition     = can(regex("^[A-Za-z0-9_./-]+\\.[A-Za-z0-9_]+$", var.lambda_handler))
    error_message = "lambda_handler debe tener el formato archivo.funcion utilizando caracteres válidos."
  }
}

variable "lambda_memory_size" {
  description = "Memoria en MiB asignada a la función. También determina la capacidad proporcional de CPU disponible durante cada invocación."
  type        = number
  default     = 256
  nullable    = false

  validation {
    condition     = var.lambda_memory_size >= 128 && var.lambda_memory_size <= 10240 && floor(var.lambda_memory_size) == var.lambda_memory_size
    error_message = "lambda_memory_size debe ser un número entero entre 128 y 10240 MiB."
  }
}

variable "lambda_timeout_seconds" {
  description = "Tiempo máximo en segundos que una invocación puede ejecutarse antes de que Lambda la interrumpa."
  type        = number
  default     = 10
  nullable    = false

  validation {
    condition     = var.lambda_timeout_seconds >= 1 && var.lambda_timeout_seconds <= 900 && floor(var.lambda_timeout_seconds) == var.lambda_timeout_seconds
    error_message = "lambda_timeout_seconds debe ser un entero entre 1 y 900 segundos."
  }
}

variable "lambda_log_retention_days" {
  description = "Días de retención de los registros de la función en CloudWatch Logs. Debe corresponder a uno de los periodos de retención admitidos por CloudWatch Logs."
  type        = number
  default     = 7
  nullable    = false

  validation {
    condition     = contains([1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1096, 1827, 2192, 2557, 2922, 3653], var.lambda_log_retention_days)
    error_message = "lambda_log_retention_days debe ser uno de los periodos de retención admitidos por CloudWatch Logs."
  }
}

variable "lambda_environment_variables" {
  description = "Variables de entorno no sensibles adicionales para la función. El nombre de la tabla y el entorno se inyectan desde la configuración del módulo."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition     = alltrue([for key in keys(var.lambda_environment_variables) : can(regex("^[A-Za-z_][A-Za-z0-9_]*$", key))])
    error_message = "Cada clave de lambda_environment_variables debe ser un nombre de variable de entorno válido."
  }
}

variable "api_name" {
  description = "Nombre de la API HTTP que publica las operaciones del backend de pedidos para la aplicación móvil."
  type        = string
  default     = "pragma-mobile-orders-test-http-api"
  nullable    = false

  validation {
    condition     = length(trimspace(var.api_name)) > 0 && length(var.api_name) <= 128
    error_message = "api_name no puede estar vacío ni superar los 128 caracteres."
  }
}

variable "api_stage_name" {
  description = "Nombre del stage de la API HTTP. El valor $default publica las rutas sin un prefijo de stage en el endpoint de invocación."
  type        = string
  default     = "$default"
  nullable    = false

  validation {
    condition     = can(regex("^[A-Za-z0-9-_/$.]{1,128}$", var.api_stage_name))
    error_message = "api_stage_name contiene caracteres no válidos o supera los 128 caracteres permitidos."
  }
}

variable "api_cors_allowed_origins" {
  description = "Orígenes autorizados para solicitudes CORS. Las aplicaciones móviles nativas no requieren CORS, por lo que la lista está vacía de forma predeterminada."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition     = alltrue([for origin in var.api_cors_allowed_origins : origin == "*" || can(regex("^https?://[^/]+$", origin))])
    error_message = "Cada origen CORS debe ser '*' o una URL HTTP/HTTPS sin ruta adicional."
  }
}

variable "api_cors_allow_credentials" {
  description = "Indica si la API HTTP admite credenciales en las solicitudes CORS. Se mantiene deshabilitado porque la app móvil no usa cookies."
  type        = bool
  default     = false
  nullable    = false
}

variable "latency_alarm_threshold_ms" {
  description = "Umbral en milisegundos para la alarma de latencia de la API. Una latencia superior al umbral durante los periodos configurados genera la alarma."
  type        = number
  default     = 1500
  nullable    = false

  validation {
    condition     = var.latency_alarm_threshold_ms >= 100 && var.latency_alarm_threshold_ms <= 29000 && floor(var.latency_alarm_threshold_ms) == var.latency_alarm_threshold_ms
    error_message = "latency_alarm_threshold_ms debe ser un entero entre 100 y 29000 milisegundos."
  }
}

variable "latency_alarm_evaluation_periods" {
  description = "Número de periodos consecutivos que deben incumplir el umbral de latencia antes de activar la alarma."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.latency_alarm_evaluation_periods >= 1 && var.latency_alarm_evaluation_periods <= 10 && floor(var.latency_alarm_evaluation_periods) == var.latency_alarm_evaluation_periods
    error_message = "latency_alarm_evaluation_periods debe ser un entero entre 1 y 10."
  }
}

variable "latency_alarm_period_seconds" {
  description = "Duración de cada periodo de evaluación de la métrica de latencia de la API en segundos."
  type        = number
  default     = 60
  nullable    = false

  validation {
    condition     = var.latency_alarm_period_seconds >= 60 && var.latency_alarm_period_seconds <= 86400 && floor(var.latency_alarm_period_seconds / 60) == var.latency_alarm_period_seconds / 60
    error_message = "latency_alarm_period_seconds debe ser un múltiplo entero de 60 entre 60 y 86400."
  }
}

variable "alarm_sns_topic_arn" {
  description = "ARN opcional de un tema SNS existente que recibe las notificaciones de la alarma. Un valor vacío crea la alarma sin acciones de notificación."
  type        = string
  default     = ""
  nullable    = false

  validation {
    condition     = var.alarm_sns_topic_arn == "" || can(regex("^arn:aws[a-z-]*:sns:[a-z0-9-]+:[0-9]{12}:[A-Za-z0-9_-]+$", var.alarm_sns_topic_arn))
    error_message = "alarm_sns_topic_arn debe estar vacío o contener un ARN SNS válido sin comodines."
  }
}