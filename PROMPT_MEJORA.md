# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `infra/modules/orders_backend/persistence_orders_table.tf` — La pieza p1 (modelado de persistencia y validación de infraestructura, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `infra/modules/orders_backend/artifacts_lambda_bucket.tf` — La pieza p2 (configuración segura y parametrización de recursos, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `infra/modules/orders_backend/compute_orders_api_function.tf` — La pieza p3 (configuración reproducible de cómputo serverless, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `infra/modules/orders_backend/api_orders_http_api.tf` — La pieza p4 (exposición segura de una API HTTP, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `infra/modules/orders_backend/api_orders_lambda_permission.tf` — La pieza p5 (autorización de mínimo privilegio entre recursos, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `infra/modules/orders_backend/observability_orders_latency_alarm.tf` — La pieza p6 (observabilidad y definición de presupuestos de latencia, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- `client/lib/orders/data/orders_api_client.dart` — La pieza p7 (integración desde Flutter y mapeo aislado de errores, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Mapa de componentes

El repo tiene una carpeta por componente. Cada uno se instala y verifica dentro de la suya.

| Componente | Carpeta | Rol | Capa | Track | Tecnologias |
|---|---|---|---|---|---|
| `infra` | `infra/` | practice | infra | Terraform (AWS) | Terraform |
| `client` | `client/` | chapter, support | client | Flutter | Flutter |

## Orden de arranque

1. `cd infra && terraform init -backend=false && terraform -chdir=modules/orders_backend init -backend=false && terraform validate && terraform -chdir=modules/orders_backend validate` — componente `infra` (practice).
2. `cd client && flutter pub get && flutter analyze` — componente `client` (chapter, support).

### Contratos entre componentes

- `infra` expone http (api: https://{apiId}.execute-api.us-east-1.amazonaws.com):
  - `POST /orders`
- `client` expone http (api: https://{apiId}.execute-api.us-east-1.amazonaws.com):
  - `POST /orders`

## Lo que le falta a este proyecto

Esto NO lo tenes que adivinar: salio de comparar el proyecto contra la arquitectura declarada del reto y de un analisis estatico del codigo. Completalo TODO.

### Boilerplate del stack que falta

Sin esto no compila ni arranca. Es andamiaje, no toca nada de lo pedagogico:

- **infra/README.md** — Sin README el candidato no sabe que recursos define el modulo ni como validarlo localmente.

### Referencias colgando en el codigo que si esta

Cada una rompe la compilacion:

- `client/test/acceptance/f3_test.dart` — `OrdersTransportRequest.toJson`: Se invoca `toJson` sobre `OrdersTransportRequest`, pero esa clase no declara ese metodo. Agregalo con su implementacion real, o usa uno de los que si declara.

### Referencias no verificadas

Referencias no verificadas para: .dart, .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
(cd infra && terraform init -backend=false && terraform -chdir=modules/orders_backend init -backend=false && terraform validate && terraform -chdir=modules/orders_backend validate) && (cd client && flutter pub get && flutter analyze)
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter Movil, Especialidad Desarrollador, Tecnología Flutter, Senior L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform para la app movil

### Misión / candidato
Desplegar la API de la app de pedidos

### Reto
- Tema: Infraestructura como codigo para el backend de una app movil
- Seniority: senior-l2
- Tipo: practical
- Título: Despliegue de Infraestructura con Terraform para Aplicación Móvil
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración Inicial de Terraform — objetivo: Configurar el entorno de Terraform para el despliegue de la infraestructura. — entregable (NO resolver): Tabla de pedidos y bucket de artefactos declarados como código de Terraform y verificados con un proveedor simulado.
- Fase 2: Despliegue de Recursos de Infraestructura — objetivo: Desplegar los recursos de infraestructura necesarios para la aplicación móvil. — entregable (NO resolver): Función Lambda de pedidos, API HTTP con la ruta POST /orders y permiso de invocación de mínimo privilegio, declarados como código y verificados con plan y apply simulados.
- Fase 3: Verificación y Optimización de la Infraestructura — objetivo: Verificar y optimizar la infraestructura desplegada para asegurar un rendimiento óptimo. — entregable (NO resolver): Alarma de latencia p95 declarada como código y cliente Flutter de verificación del contrato POST /orders, con umbrales, respuestas y fallos observables.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: infra/environments/dev/terraform.tfvars ===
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

// === ARCHIVO: infra/outputs.tf ===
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

// === ARCHIVO: infra/main.tf ===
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

// === ARCHIVO: infra/versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

// === ARCHIVO: infra/providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: infra/modules/orders_backend/variables.tf ===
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

// === ARCHIVO: infra/modules/orders_backend/persistence_orders_table.tf ===
# La tabla mantiene la capacidad bajo demanda y protege los pedidos sin requerir
# aprovisionamiento manual ni exponer datos sin cifrar.
# TODO(reto): implementa este bloque
# resource "aws_dynamodb_table" "orders" {
# }

// === ARCHIVO: infra/modules/orders_backend/artifacts_lambda_bucket.tf ===
# El bucket queda bloqueado contra destruccion y validado con las reglas DNS de
# S3 para que los artefactos de despliegue no puedan eliminarse accidentalmente.
# TODO(reto): implementa este bloque
# resource "aws_s3_bucket" "lambda_artifacts" {
# }

// === ARCHIVO: infra/modules/orders_backend/compute_orders_api_function.tf ===
# La funcion recibe unicamente el contexto necesario para atender POST /orders:
# artefacto, rol, tabla y limites conservadores de ejecucion.
# TODO(reto): implementa este bloque
# resource "aws_lambda_function" "orders_api" {
# }

// === ARCHIVO: infra/modules/orders_backend/api_orders_http_api.tf ===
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

// === ARCHIVO: infra/modules/orders_backend/api_orders_lambda_permission.tf ===
# TODO(reto): implementa este bloque
# resource "aws_lambda_permission" "orders_api_gateway" {
# }

// === ARCHIVO: infra/modules/orders_backend/observability_orders_latency_alarm.tf ===
# TODO(reto): implementa este bloque
# resource "aws_cloudwatch_metric_alarm" "orders_api_latency" {
# }

// === ARCHIVO: infra/tests/acceptance/f1.tftest.hcl ===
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

// === ARCHIVO: infra/tests/acceptance/f2.tftest.hcl ===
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

// === ARCHIVO: infra/tests/acceptance/f3.tftest.hcl ===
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

// === ARCHIVO: infra/variables.tf ===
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

// === ARCHIVO: client/lib/main.dart ===
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/material.dart';

import 'orders/data/orders_api_client.dart';
import 'orders/domain/models/orders_api_config.dart';
import 'orders/domain/ports/orders_transport.dart';

// Punto de entrada. La configuracion de la API (URI base y timeout) se toma de
// --dart-define=ORDERS_API_URL y se monta aqui: el cliente de pedidos recibe la
// configuracion por constructor y el resto de la app la consume desde el arbol.
void main() {
  runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        debugPrint('Flutter framework error: ${details.exceptionAsString()}');
      };

      PlatformDispatcher.instance.onError =
          (Object error, StackTrace stack) {
        debugPrint('Uncaught platform error: $error');
        debugPrintStack(stackTrace: stack);
        return true;
      };

      final OrdersApiConfig config = OrdersApiConfig.fromEnvironment();
      final OrdersApiClient client = OrdersApiClient(
        transport: _HttpOrdersTransport(
          httpClient: HttpClient()..connectionTimeout = config.timeout,
          timeout: config.timeout,
        ),
        config: config,
      );

      runApp(OrdersApp(config: config, client: client));
    },
    (Object error, StackTrace stack) {
      debugPrint('Uncaught zone error: $error');
      debugPrintStack(stackTrace: stack);
    },
  );
}

// Adaptador de salida que ejecuta las solicitudes HTTP reales usando dart:io.
// No contiene credenciales: la URI base llega por configuracion publica.
final class _HttpOrdersTransport implements OrdersTransport {
  final HttpClient _httpClient;
  final Duration _timeout;

  _HttpOrdersTransport({
    required HttpClient httpClient,
    required Duration timeout,
  })  : _httpClient = httpClient,
        _timeout = timeout;

  @override
  Future<OrdersTransportResponse> send(OrdersTransportRequest request) {
    return _execute(request).timeout(_timeout);
  }

  Future<OrdersTransportResponse> _execute(
    OrdersTransportRequest request,
  ) async {
    final HttpClientRequest httpRequest =
        await _httpClient.openUrl(request.method, request.uri);

    request.headers.forEach((String name, String value) {
      httpRequest.headers.set(name, value);
    });

    if (request.hasBody) {
      httpRequest.write(request.body);
    }

    final HttpClientResponse httpResponse = await httpRequest.close();
    final String body = await utf8.decodeStream(httpResponse);

    final Map<String, String> headers = <String, String>{};
    httpResponse.headers.forEach((String name, List<String> values) {
      headers[name] = values.join(', ');
    });

    return OrdersTransportResponse(
      statusCode: httpResponse.statusCode,
      body: body,
      headers: headers,
    );
  }
}

class OrdersApp extends StatelessWidget {
  const OrdersApp({super.key, this.config, this.client});

  static const Color _seedColor = Color(0xFF1565C0);

  final OrdersApiConfig? config;
  final OrdersApiClient? client;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Orders',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _seedColor),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      home: OrdersHomePage(config: config, client: client),
    );
  }
}

class OrdersHomePage extends StatelessWidget {
  const OrdersHomePage({super.key, this.config, this.client});

  final OrdersApiConfig? config;
  final OrdersApiClient? client;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final OrdersApiConfig? currentConfig = config;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  Icons.receipt_long_outlined,
                  size: 64,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  'Orders app running',
                  style: theme.textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Application entry point ready. Feature screens are built '
                  'on top of the orders domain and data layers.',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                if (currentConfig != null) ...<Widget>[
                  const SizedBox(height: 16),
                  Text(
                    'POST ${currentConfig.createOrderUri}',
                    style: theme.textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// === ARCHIVO: client/pubspec.yaml ===
name: reto
description: Reto de aprendizaje.
publish_to: none
version: 1.0.0+1

environment:
  sdk: ">=3.12.0 <4.0.0"

dependencies:
  flutter:
    sdk: flutter

dev_dependencies:
  flutter_test:
    sdk: flutter

flutter:
  uses-material-design: true

// === ARCHIVO: client/analysis_options.yaml ===
analyzer:
  exclude:
    - _pendiente/**

// === ARCHIVO: client/lib/orders/domain/ports/orders_transport.dart ===
/// Contrato mínimo de salida HTTP para el adaptador de pedidos.
///
/// La implementación puede usar `package:http`, un cliente corporativo o un
/// doble de pruebas. Los errores de socket y cancelación se propagan tal cual;
/// su traducción a [OrderFailure] pertenece al adaptador que invoca el puerto.
abstract interface class OrdersTransport {
  Future<OrdersTransportResponse> send(OrdersTransportRequest request);
}

/// Petición HTTP inmutable, sin dependencias de Flutter ni de AWS.
///
/// El cuerpo ya debe estar serializado como JSON. Las cabeceras se exponen
/// como mapa para que el adaptador pueda añadir identificadores de correlación
/// sin acoplar el dominio a una librería de red concreta.
final class OrdersTransportRequest {
  static const String postMethod = 'POST';

  static const Map<String, String> jsonHeaders = <String, String>{
    'accept': 'application/json',
    'content-type': 'application/json; charset=utf-8',
  };

  final String method;
  final Uri uri;
  final Map<String, String> headers;
  final String body;

  const OrdersTransportRequest({
    required this.uri,
    required this.body,
    this.method = postMethod,
    this.headers = jsonHeaders,
  }) : assert(method != '');

  bool get hasBody => body.isNotEmpty;

  String? header(String name) {
    final normalizedName = name.toLowerCase();
    for (final entry in headers.entries) {
      if (entry.key.toLowerCase() == normalizedName) {
        return entry.value;
      }
    }
    return null;
  }

  OrdersTransportRequest copyWith({
    String? method,
    Uri? uri,
    Map<String, String>? headers,
    String? body,
  }) {
    return OrdersTransportRequest(
      method: method ?? this.method,
      uri: uri ?? this.uri,
      headers: headers ?? this.headers,
      body: body ?? this.body,
    );
  }

  @override
  String toString() => 'OrdersTransportRequest(method: $method, uri: $uri)';
}

/// Respuesta HTTP normalizada que necesita el adaptador para decidir el
/// resultado de la operación.
///
/// Un estado fuera del rango 2xx no se convierte aquí en excepción: primero se
/// conserva el código y el cuerpo para que el adaptador pueda distinguir una
/// validación rechazada, una indisponibilidad temporal u otro fallo.
final class OrdersTransportResponse {
  final int statusCode;
  final String body;
  final Map<String, String> headers;

  const OrdersTransportResponse({
    required this.statusCode,
    required this.body,
    this.headers = const <String, String>{},
  });

  bool get isSuccessful => statusCode >= 200 && statusCode < 300;

  bool get isClientError => statusCode >= 400 && statusCode < 500;

  bool get isServerError => statusCode >= 500 && statusCode < 600;

  bool get hasBody => body.trim().isNotEmpty;

  String? header(String name) {
    final normalizedName = name.toLowerCase();
    for (final entry in headers.entries) {
      if (entry.key.toLowerCase() == normalizedName) {
        return entry.value;
      }
    }
    return null;
  }

  @override
  String toString() {
    return 'OrdersTransportResponse(statusCode: $statusCode, '
        'bodyLength: ${body.length})';
  }
}

// === ARCHIVO: client/lib/orders/domain/models/orders_api_config.dart ===
import 'order_failure.dart';

/// Configuración inmutable del endpoint que consume la aplicación móvil.
///
/// La URL se inyecta en compilación con
/// `--dart-define=ORDERS_API_URL=https://...`. No se incluye un endpoint real
/// de respaldo: desplegar contra un entorno equivocado es peor que fallar de
/// forma explícita durante el arranque.
final class OrdersApiConfig {
  static const String environmentKey = 'ORDERS_API_URL';
  static const Duration defaultTimeout = Duration(seconds: 10);

  final Uri baseUri;
  final Duration timeout;

  const OrdersApiConfig({
    required this.baseUri,
    this.timeout = defaultTimeout,
  });

  /// Construye y valida la configuración usando el valor de compilación.
  ///
  /// Se permite HTTP únicamente para loopback, útil en un emulador o durante
  /// desarrollo local. Cualquier host remoto debe usar TLS.
  factory OrdersApiConfig.fromEnvironment({
    Duration timeout = defaultTimeout,
  }) {
    const configuredUrl = String.fromEnvironment(environmentKey);

    if (configuredUrl.trim().isEmpty) {
      throw const OrderValidationFailure(
        'Falta la URL base del servicio de pedidos. '
        'Defina ORDERS_API_URL mediante --dart-define.',
        field: environmentKey,
      );
    }

    final Uri parsedUri;
    try {
      parsedUri = Uri.parse(configuredUrl.trim());
    } on FormatException catch (error) {
      throw OrderValidationFailure(
        'La URL configurada para el servicio de pedidos no es válida.',
        field: environmentKey,
        rejectedValue: configuredUrl,
        cause: error,
      );
    }

    final config = OrdersApiConfig(baseUri: parsedUri, timeout: timeout);
    config.validate();
    return config;
  }

  factory OrdersApiConfig.validated({
    required Uri baseUri,
    Duration timeout = defaultTimeout,
  }) {
    final config = OrdersApiConfig(baseUri: baseUri, timeout: timeout);
    config.validate();
    return config;
  }

  /// URI completa de la operación de creación de pedidos.
  Uri get ordersUri => uriFor('/orders');

  /// Alias explícito para consumidores que nombran la operación y no el
  /// recurso. Ambos getters resuelven exactamente el mismo endpoint.
  Uri get createOrderUri => ordersUri;

  /// Resuelve una ruta conservando un posible stage del API, por ejemplo
  /// `https://host/prod` + `/orders` => `https://host/prod/orders`.
  Uri uriFor(String path) {
    validate();

    if (path.trim().isEmpty) {
      throw const OrderValidationFailure(
        'La ruta del recurso no puede estar vacía.',
        field: 'path',
      );
    }

    final normalizedPath = path.startsWith('/') ? path : '/$path';
    final basePath = baseUri.path;

    String resolvedPath;
    if (basePath.isEmpty || basePath == '/') {
      resolvedPath = normalizedPath;
    } else {
      final prefix = basePath.endsWith('/')
          ? basePath.substring(0, basePath.length - 1)
          : basePath;
      resolvedPath = '$prefix$normalizedPath';
    }

    return baseUri.replace(
      path: resolvedPath,
      query: null,
      fragment: null,
    );
  }

  void validate() {
    if (!baseUri.hasScheme || baseUri.host.trim().isEmpty) {
      throw OrderValidationFailure(
        'La URI base debe ser absoluta e incluir un host.',
        field: environmentKey,
        rejectedValue: baseUri.toString(),
      );
    }

    final isHttps = baseUri.scheme.toLowerCase() == 'https';
    final isLocalHttp = baseUri.scheme.toLowerCase() == 'http' &&
        _isLoopback(baseUri.host);

    if (!isHttps && !isLocalHttp) {
      throw OrderValidationFailure(
        'El servicio remoto de pedidos debe usar HTTPS.',
        field: environmentKey,
        rejectedValue: baseUri.toString(),
      );
    }

    if (baseUri.userInfo.isNotEmpty) {
      throw OrderValidationFailure(
        'La URI base no debe contener credenciales.',
        field: environmentKey,
      );
    }

    if (timeout <= Duration.zero) {
      throw OrderValidationFailure(
        'El timeout del cliente debe ser mayor que cero.',
        field: 'timeout',
        rejectedValue: timeout,
      );
    }
  }

  static bool _isLoopback(String host) {
    final normalizedHost = host.toLowerCase();
    return normalizedHost == 'localhost' ||
        normalizedHost == '127.0.0.1' ||
        normalizedHost == '::1';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is OrdersApiConfig &&
            other.baseUri == baseUri &&
            other.timeout == timeout;
  }

  @override
  int get hashCode => Object.hash(baseUri, timeout);

  @override
  String toString() {
    return 'OrdersApiConfig(baseUri: $baseUri, timeout: $timeout)';
  }
}

// === ARCHIVO: client/lib/orders/domain/models/order_item.dart ===
import 'order_failure.dart';

/// Línea de pedido inmutable compartida por la solicitud y su representación
/// JSON.
///
/// `quantity` se modela como entero porque representa unidades discretas. Los
/// importes se conservan como `double` y la serialización mantiene los nombres
/// exactos del contrato: `sku`, `quantity` y `unitPrice`.
final class OrderItem {
  final String sku;
  final int quantity;
  final double unitPrice;

  const OrderItem({
    required this.sku,
    required this.quantity,
    required this.unitPrice,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    final rawSku = json['sku'];
    if (rawSku is! String || rawSku.trim().isEmpty) {
      throw OrderValidationFailure(
        'El SKU del artículo es obligatorio.',
        field: 'sku',
        rejectedValue: rawSku,
      );
    }

    final rawQuantity = json['quantity'];
    final int quantity;
    if (rawQuantity is int) {
      quantity = rawQuantity;
    } else if (rawQuantity is num &&
        rawQuantity.isFinite &&
        rawQuantity == rawQuantity.roundToDouble()) {
      quantity = rawQuantity.toInt();
    } else {
      throw OrderValidationFailure(
        'La cantidad debe ser un número entero.',
        field: 'quantity',
        rejectedValue: rawQuantity,
      );
    }

    final rawUnitPrice = json['unitPrice'];
    if (rawUnitPrice is! num) {
      throw OrderValidationFailure(
        'El precio unitario debe ser numérico.',
        field: 'unitPrice',
        rejectedValue: rawUnitPrice,
      );
    }

    final item = OrderItem(
      sku: rawSku,
      quantity: quantity,
      unitPrice: rawUnitPrice.toDouble(),
    );
    item._validate();
    return item;
  }

  Map<String, dynamic> toJson() {
    _validate();
    return <String, dynamic>{
      'sku': sku,
      'quantity': quantity,
      'unitPrice': unitPrice,
    };
  }

  double get subtotal => quantity * unitPrice;

  OrderItem copyWith({
    String? sku,
    int? quantity,
    double? unitPrice,
  }) {
    return OrderItem(
      sku: sku ?? this.sku,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }

  void _validate() {
    if (sku.trim().isEmpty) {
      throw OrderValidationFailure(
        'El SKU del artículo es obligatorio.',
        field: 'sku',
        rejectedValue: sku,
      );
    }
    if (quantity <= 0) {
      throw OrderValidationFailure(
        'La cantidad debe ser mayor que cero.',
        field: 'quantity',
        rejectedValue: quantity,
      );
    }
    if (!unitPrice.isFinite || unitPrice < 0) {
      throw OrderValidationFailure(
        'El precio unitario debe ser finito y no negativo.',
        field: 'unitPrice',
        rejectedValue: unitPrice,
      );
    }
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is OrderItem &&
            other.sku == sku &&
            other.quantity == quantity &&
            other.unitPrice == unitPrice;
  }

  @override
  int get hashCode => Object.hash(sku, quantity, unitPrice);

  @override
  String toString() {
    return 'OrderItem(sku: $sku, quantity: $quantity, '
        'unitPrice: $unitPrice)';
  }
}

// === ARCHIVO: client/lib/orders/domain/models/create_order_request.dart ===
import 'order_failure.dart';
import 'order_item.dart';

/// Cuerpo de la operación `POST /orders`.
///
/// `total` se envía como un dato del contrato y no se recalcula a partir de
/// las líneas: un backend puede incorporar impuestos, descuentos o costes de
/// envío que no forman parte de este modelo. La validación comprueba su forma,
/// pero deja las reglas comerciales al servicio dueño del pedido.
final class CreateOrderRequest {
  final String customerId;
  final List<OrderItem> items;
  final double total;
  final String? notes;

  const CreateOrderRequest({
    required this.customerId,
    required this.items,
    required this.total,
    this.notes,
  });

  factory CreateOrderRequest.fromJson(Map<String, dynamic> json) {
    final rawCustomerId = json['customerId'];
    if (rawCustomerId is! String || rawCustomerId.trim().isEmpty) {
      throw OrderValidationFailure(
        'El identificador del cliente es obligatorio.',
        field: 'customerId',
        rejectedValue: rawCustomerId,
      );
    }

    final rawItems = json['items'];
    if (rawItems is! List || rawItems.isEmpty) {
      throw OrderValidationFailure(
        'El pedido debe contener al menos un artículo.',
        field: 'items',
        rejectedValue: rawItems,
      );
    }

    final parsedItems = <OrderItem>[];
    for (var index = 0; index < rawItems.length; index++) {
      final rawItem = rawItems[index];
      if (rawItem is Map<String, dynamic>) {
        parsedItems.add(OrderItem.fromJson(rawItem));
      } else if (rawItem is Map) {
        parsedItems.add(
          OrderItem.fromJson(Map<String, dynamic>.from(rawItem)),
        );
      } else {
        throw OrderValidationFailure(
          'La línea ${index + 1} no tiene formato de objeto JSON.',
          field: 'items[$index]',
          rejectedValue: rawItem,
        );
      }
    }

    final rawTotal = json['total'];
    if (rawTotal is! num) {
      throw OrderValidationFailure(
        'El total del pedido debe ser numérico.',
        field: 'total',
        rejectedValue: rawTotal,
      );
    }

    final rawNotes = json['notes'];
    if (rawNotes != null && rawNotes is! String) {
      throw OrderValidationFailure(
        'Las notas del pedido deben ser texto.',
        field: 'notes',
        rejectedValue: rawNotes,
      );
    }

    final request = CreateOrderRequest(
      customerId: rawCustomerId,
      items: List<OrderItem>.unmodifiable(parsedItems),
      total: rawTotal.toDouble(),
      notes: rawNotes as String?,
    );
    request._validate();
    return request;
  }

  Map<String, dynamic> toJson() {
    _validate();

    return <String, dynamic>{
      'customerId': customerId,
      'items': items
          .map((item) => item.toJson())
          .toList(growable: false),
      'total': total,
      if (notes != null) 'notes': notes,
    };
  }

  double get itemsSubtotal {
    return items.fold<double>(
      0,
      (accumulated, item) => accumulated + item.subtotal,
    );
  }

  CreateOrderRequest copyWith({
    String? customerId,
    List<OrderItem>? items,
    double? total,
    String? notes,
    bool clearNotes = false,
  }) {
    return CreateOrderRequest(
      customerId: customerId ?? this.customerId,
      items: items ?? this.items,
      total: total ?? this.total,
      notes: clearNotes ? null : notes ?? this.notes,
    );
  }

  void _validate() {
    if (customerId.trim().isEmpty) {
      throw OrderValidationFailure(
        'El identificador del cliente es obligatorio.',
        field: 'customerId',
        rejectedValue: customerId,
      );
    }

    if (items.isEmpty) {
      throw OrderValidationFailure(
        'El pedido debe contener al menos un artículo.',
        field: 'items',
        rejectedValue: items,
      );
    }

    if (!total.isFinite || total < 0) {
      throw OrderValidationFailure(
        'El total debe ser finito y no negativo.',
        field: 'total',
        rejectedValue: total,
      );
    }

    for (var index = 0; index < items.length; index++) {
      try {
        items[index].toJson();
      } on OrderValidationFailure catch (failure) {
        throw OrderValidationFailure(
          'La línea ${index + 1} no es válida: ${failure.message}',
          field: 'items[$index].${failure.field}',
          rejectedValue: failure.rejectedValue,
          cause: failure,
        );
      }
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! CreateOrderRequest ||
        other.customerId != customerId ||
        other.total != total ||
        other.notes != notes ||
        other.items.length != items.length) {
      return false;
    }

    for (var index = 0; index < items.length; index++) {
      if (other.items[index] != items[index]) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    return Object.hash(
      customerId,
      Object.hashAll(items),
      total,
      notes,
    );
  }

  @override
  String toString() {
    return 'CreateOrderRequest(customerId: $customerId, '
        'items: ${items.length}, total: $total)';
  }
}

// === ARCHIVO: client/lib/orders/domain/models/order_receipt.dart ===
import 'order_failure.dart';

/// Confirmación mínima devuelta por el backend después de crear un pedido.
///
/// `createdAt` conserva el valor ISO-8601 recibido para no perder precisión ni
/// zona horaria durante una serialización posterior. Quien necesite operar con
/// fechas puede usar [createdAtDate], que devuelve `null` si el servidor envía
/// un formato no reconocido.
final class OrderReceipt {
  final String orderId;
  final String status;
  final String createdAt;

  const OrderReceipt({
    required this.orderId,
    required this.status,
    required this.createdAt,
  });

  factory OrderReceipt.fromJson(Map<String, dynamic> json) {
    final rawOrderId = json['orderId'];
    if (rawOrderId is! String || rawOrderId.trim().isEmpty) {
      throw OrderValidationFailure(
        'La respuesta no contiene un orderId válido.',
        field: 'orderId',
        rejectedValue: rawOrderId,
      );
    }

    final rawStatus = json['status'];
    if (rawStatus is! String || rawStatus.trim().isEmpty) {
      throw OrderValidationFailure(
        'La respuesta no contiene un estado de pedido válido.',
        field: 'status',
        rejectedValue: rawStatus,
      );
    }

    final rawCreatedAt = json['createdAt'];
    if (rawCreatedAt is! String || rawCreatedAt.trim().isEmpty) {
      throw OrderValidationFailure(
        'La respuesta no contiene la fecha de creación del pedido.',
        field: 'createdAt',
        rejectedValue: rawCreatedAt,
      );
    }

    return OrderReceipt(
      orderId: rawOrderId,
      status: rawStatus,
      createdAt: rawCreatedAt,
    );
  }

  DateTime? get createdAtDate => DateTime.tryParse(createdAt);

  bool get isAccepted {
    final normalizedStatus = status.trim().toUpperCase();
    return normalizedStatus == 'ACCEPTED' ||
        normalizedStatus == 'CONFIRMED' ||
        normalizedStatus == 'CREATED';
  }

  bool get isPending => status.trim().toUpperCase() == 'PENDING';

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'orderId': orderId,
      'status': status,
      'createdAt': createdAt,
    };
  }

  OrderReceipt copyWith({
    String? orderId,
    String? status,
    String? createdAt,
  }) {
    return OrderReceipt(
      orderId: orderId ?? this.orderId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is OrderReceipt &&
            other.orderId == orderId &&
            other.status == status &&
            other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(orderId, status, createdAt);

  @override
  String toString() {
    return 'OrderReceipt(orderId: $orderId, status: $status, '
        'createdAt: $createdAt)';
  }
}

// === ARCHIVO: client/lib/orders/domain/models/order_failure.dart ===
/// Fallo base de las operaciones de pedidos.
///
/// La jerarquía sellada permite que la capa de presentación decida la acción
/// de UI sin inspeccionar excepciones de red ni acoplarse al paquete HTTP.
sealed class OrderFailure implements Exception {
  final String message;
  final Object? cause;

  const OrderFailure(this.message, {this.cause});

  String get code => 'order_failure';

  @override
  String toString() {
    final base = '$runtimeType($code): $message';
    return cause == null ? base : '$base | cause: $cause';
  }
}

/// Datos locales o respuesta del servidor que no cumplen el contrato.
final class OrderValidationFailure extends OrderFailure {
  final String field;
  final Object? rejectedValue;

  const OrderValidationFailure(
    super.message, {
    this.field = 'order',
    this.rejectedValue,
    super.cause,
  });

  @override
  String get code => 'validation';

  bool get hasRejectedValue => rejectedValue != null;

  OrderValidationFailure copyWith({
    String? message,
    String? field,
    Object? rejectedValue,
    Object? cause,
  }) {
    return OrderValidationFailure(
      message ?? this.message,
      field: field ?? this.field,
      rejectedValue: rejectedValue ?? this.rejectedValue,
      cause: cause ?? this.cause,
    );
  }

  @override
  String toString() {
    return 'OrderValidationFailure(field: $field, message: $message, '
        'rejectedValue: $rejectedValue)';
  }
}

/// La operación superó el tiempo máximo configurado.
final class OrderTimeoutFailure extends OrderFailure {
  final Duration timeout;

  const OrderTimeoutFailure(
    super.message, {
    required this.timeout,
    super.cause,
  });

  @override
  String get code => 'timeout';

  int get timeoutInMillis => timeout.inMilliseconds;

  OrderTimeoutFailure copyWith({
    String? message,
    Duration? timeout,
    Object? cause,
  }) {
    return OrderTimeoutFailure(
      message ?? this.message,
      timeout: timeout ?? this.timeout,
      cause: cause ?? this.cause,
    );
  }

  @override
  String toString() {
    return 'OrderTimeoutFailure(timeout: $timeout, message: $message)';
  }
}

/// El servicio no pudo atender la solicitud o no fue posible alcanzarlo.
///
/// `retryable` expresa una recomendación del adaptador, no una política de
/// reintento automática. La capa de aplicación conserva el control sobre si
/// conviene volver a intentarlo y cómo informar al usuario.
final class OrderUnavailableFailure extends OrderFailure {
  final int? statusCode;
  final bool retryable;

  const OrderUnavailableFailure(
    super.message, {
    this.statusCode,
    this.retryable = true,
    super.cause,
  });

  @override
  String get code => 'unavailable';

  bool get hasHttpStatus => statusCode != null;

  bool get isServerError {
    final code = statusCode;
    return code != null && code >= 500 && code < 600;
  }

  OrderUnavailableFailure copyWith({
    String? message,
    int? statusCode,
    bool? retryable,
    Object? cause,
  }) {
    return OrderUnavailableFailure(
      message ?? this.message,
      statusCode: statusCode ?? this.statusCode,
      retryable: retryable ?? this.retryable,
      cause: cause ?? this.cause,
    );
  }

  @override
  String toString() {
    return 'OrderUnavailableFailure(statusCode: $statusCode, '
        'retryable: $retryable, message: $message)';
  }
}

/// Alias semántico para consumidores que describen el fallo como
/// indisponibilidad del servicio en lugar de pedido no disponible.
typedef OrderServiceUnavailableFailure = OrderUnavailableFailure;

// === ARCHIVO: client/lib/orders/data/orders_api_client.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
// ignore_for_file: unused_field, unused_element, unused_element_parameter, unused_import

import 'dart:async';
import 'dart:convert';

import '../domain/models/create_order_request.dart';
import '../domain/models/order_failure.dart';
import '../domain/models/order_receipt.dart';
import '../domain/models/orders_api_config.dart';
import '../domain/ports/orders_transport.dart';

/// Adaptador de salida que ejecuta la operación `POST /orders`.
///
/// El cliente no conoce HTTP, relojes, ni widgets: serializa el contrato, lo
/// entrega al puerto [OrdersTransport] y traduce el resultado a [OrderReceipt]
/// u [OrderFailure]. Los reintentos, la navegación y cualquier decisión de
/// presentación quedan fuera de esta clase.
final class OrdersApiClient {
  static const Map<String, String> _jsonHeaders = <String, String>{
    'content-type': 'application/json',
    'accept': 'application/json',
  };

  static const String _defaultRejectionMessage =
      'El servicio de pedidos rechazó la solicitud por datos inválidos.';

  final OrdersTransport _transport;
  final OrdersApiConfig _config;

  const OrdersApiClient({
    required OrdersTransport transport,
    required OrdersApiConfig config,
  })  : _transport = transport,
        _config = config;

  Future<OrderReceipt> createOrder(CreateOrderRequest request) async {
    throw UnimplementedError('TODO(reto): createOrder');
  }

  OrderReceipt _decodeReceipt(OrdersTransportResponse response) {
    throw UnimplementedError('TODO(reto): _decodeReceipt');
  }

  OrderValidationFailure _validationFailureFrom(
    OrdersTransportResponse response,
  ) {
    throw UnimplementedError('TODO(reto): _validationFailureFrom');
  }

  Map<String, dynamic>? _decodeObject(String body) {
    throw UnimplementedError('TODO(reto): _decodeObject');
  }

  _ErrorDetails _readErrorDetails(Map<String, dynamic>? payload) {
    throw UnimplementedError('TODO(reto): _readErrorDetails');
  }

  Map<String, dynamic>? _asStringMap(Object? value) {
    throw UnimplementedError('TODO(reto): _asStringMap');
  }

  String? _firstNonEmptyString(
    List<Map<String, dynamic>> containers,
    List<String> keys,
  ) {
    throw UnimplementedError('TODO(reto): _firstNonEmptyString');
  }

  Object? _firstPresentValue(
    List<Map<String, dynamic>> containers,
    List<String> keys,
  ) {
    throw UnimplementedError('TODO(reto): _firstPresentValue');
  }

  String _messageForStatus(int statusCode) {
    throw UnimplementedError('TODO(reto): _messageForStatus');
  }
}

final class _ErrorDetails {
  final String message;
  final String field;
  final Object? rejectedValue;

  const _ErrorDetails({
    required this.message,
    required this.field,
    this.rejectedValue,
  });
}

// === ARCHIVO: client/test/acceptance/f3_test.dart ===
import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import '../../lib/orders/data/orders_api_client.dart';
import '../../lib/orders/domain/models/create_order_request.dart';
import '../../lib/orders/domain/models/order_failure.dart';
import '../../lib/orders/domain/models/order_item.dart';
import '../../lib/orders/domain/models/orders_api_config.dart';
import '../../lib/orders/domain/ports/orders_transport.dart';

class _FakeOrdersTransport implements OrdersTransport {
  final Future<OrdersTransportResponse> Function(
    OrdersTransportRequest request,
  ) onSend;

  final List<OrdersTransportRequest> sentRequests =
      <OrdersTransportRequest>[];

  _FakeOrdersTransport(this.onSend);

  @override
  Future<OrdersTransportResponse> send(OrdersTransportRequest request) {
    sentRequests.add(request);
    return onSend(request);
  }
}

CreateOrderRequest _validRequest() {
  return const CreateOrderRequest(
    customerId: 'customer-42',
    items: <OrderItem>[
      OrderItem(sku: 'SKU-COFFEE-01', quantity: 2, unitPrice: 12.5),
    ],
    total: 25.0,
    notes: 'Entregar en portería',
  );
}

void main() {
  final config = OrdersApiConfig(
    baseUri: Uri.parse('https://orders.example.com'),
    timeout: const Duration(seconds: 2),
  );

  group('OrdersApiClient', () {
    test('f3_cliente_crea_pedido_y_decodifica_recibo', () async {
      final transport = _FakeOrdersTransport((request) async {
        return OrdersTransportResponse(
          statusCode: 201,
          body: jsonEncode(<String, dynamic>{
            'orderId': 'order-789',
            'status': 'confirmed',
            'createdAt': '2026-01-15T10:30:00Z',
          }),
          headers: const <String, String>{
            'content-type': 'application/json',
          },
        );
      });
      final client = OrdersApiClient(transport: transport, config: config);
      final request = _validRequest();

      final receipt = await client.createOrder(request);

      expect(receipt.orderId, 'order-789');
      expect(receipt.status, 'confirmed');
      expect(receipt.createdAt, '2026-01-15T10:30:00Z');
      expect(receipt.isAccepted, isTrue);

      expect(transport.sentRequests, hasLength(1));
      final sent = transport.sentRequests.single;
      expect(sent.method, 'POST');
      expect(sent.uri, config.createOrderUri);
      expect(sent.uri.path, endsWith('/orders'));
      expect(sent.header('content-type'), contains('application/json'));
      expect(jsonDecode(sent.body), request.toJson());
    });

    test('f3_cliente_mapea_validacion_400', () async {
      final transport = _FakeOrdersTransport((request) async {
        return OrdersTransportResponse(
          statusCode: 400,
          body: jsonEncode(<String, dynamic>{
            'message': 'La cantidad debe ser mayor que cero.',
            'field': 'quantity',
            'rejectedValue': 0,
          }),
          headers: const <String, String>{
            'content-type': 'application/json',
          },
        );
      });
      final client = OrdersApiClient(transport: transport, config: config);

      try {
        await client.createOrder(_validRequest());
        fail('Se esperaba una OrderValidationFailure.');
      } on OrderValidationFailure catch (failure) {
        expect(failure.field, 'quantity');
        expect(failure.message, 'La cantidad debe ser mayor que cero.');
        expect(failure.rejectedValue, 0);
      }

      expect(transport.sentRequests, hasLength(1));
    });

    test('f3_cliente_mapea_timeout_sin_reintento_oculto', () async {
      final transport = _FakeOrdersTransport((request) async {
        throw TimeoutException(
          'El transporte agotó el tiempo de espera.',
          config.timeout,
        );
      });
      final client = OrdersApiClient(transport: transport, config: config);

      try {
        await client.createOrder(_validRequest());
        fail('Se esperaba una OrderTimeoutFailure.');
      } on OrderTimeoutFailure catch (failure) {
        expect(failure.timeout, config.timeout);
        expect(failure.cause, isA<TimeoutException>());
      }

      expect(transport.sentRequests, hasLength(1));
    });
  });
}

// === ARCHIVO: client/lib/android/app/src/main/AndroidManifest.xml ===
<manifest xmlns:android="http://schemas.android.com/apk/res/android">

    <!-- La aplicación consume el contrato HTTPS de pedidos; no requiere permisos
         de ubicación, contactos, almacenamiento ni otros permisos sensibles. -->
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />

    <application
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher"
        android:label="reto"
        android:usesCleartextTraffic="false">

        <activity
            android:name=".MainActivity"
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
            android:exported="true"
            android:hardwareAccelerated="true"
            android:launchMode="singleTop"
            android:theme="@style/LaunchTheme"
            android:windowSoftInputMode="adjustResize">

            <!-- Mantiene el tema normal de Flutter después de mostrar la
                 pantalla de arranque mientras se inicializa el motor. -->
            <meta-data
                android:name="io.flutter.embedding.android.NormalTheme"
                android:resource="@style/NormalTheme" />

            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>

        <!-- Declara el embedding v2 utilizado por Flutter 3.27. -->
        <meta-data
            android:name="flutterEmbedding"
            android:value="2" />
    </application>

    <!-- Permite que el motor localice actividades capaces de procesar texto
         seleccionado, conforme a las reglas de visibilidad de paquetes. -->
    <queries>
        <intent>
            <action android:name="android.intent.action.PROCESS_TEXT" />
            <data android:mimeType="text/plain" />
        </intent>
    </queries>
</manifest>
```
