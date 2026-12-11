# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Despliegue de Infraestructura con Terraform para Aplicación Móvil**.

| | |
|---|---|
| Tema | Infraestructura como codigo para el backend de una app movil |
| Nivel | senior-l2 |
| Chapter | Móvil |
| Especialidad | Terraform (AWS) |
| Stack | HCL / Terraform con AWS Provider |
| Patron arquitectonico | Root module por entorno que compone un módulo reutilizable orders_backend, con un archivo .tf por pieza de infraestructura, variables validadas y precondiciones por recurso |
| Tiempo estimado | 8 horas |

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

## Receta del stack

Esqueleto obligatorio:

- `main.tf con los recursos`
- `variables.tf con las variables (sin default)`
- `outputs.tf con los valores expuestos`
- `versions.tf con required_version y required_providers`
- `environments/dev/terraform.tfvars con los valores`
- `README.md con la topologia y como validar (init -backend=false, validate)`

Trampas conocidas:

- NUNCA incluyas `apply`, `destroy` ni `deploy` (terraform apply/destroy, cdk deploy/destroy, sam deploy, aws cloudformation deploy) en README, scripts ni instrucciones: el reto se valida y se revisa, no se despliega.
- Cero credenciales hardcodeadas: nada de claves `AKIA...`, `aws_secret_access_key` ni `secret_key` literales. La autenticacion la resuelve el entorno del candidato (perfil o variables de entorno), nunca el codigo.
- Sin backend remoto real: nada de `backend "s3"` con un bucket concreto. Usa estado local (`backend "local"`) o no declares backend; la verificacion corre con `init -backend=false`.
- `versions.tf` declara `required_version` como RANGO (`>= 1.5`) y `required_providers` con `source = "hashicorp/aws"` y `version = "~> 5.0"` (una version que exista); nunca versiones exactas.
- Las variables de `variables.tf` NO llevan `default`: todos los valores van en `environments/dev/terraform.tfvars`.
- Para leer recursos que ya existen usa data sources (`aws_kms_key`, `aws_iam_role`, `aws_dynamodb_table`...) por nombre o alias, nunca `terraform_remote_state`.
- El codigo tiene que pasar `terraform fmt -check`: indentacion de 2 espacios y `=` alineados dentro de cada bloque.

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Segui el orden de arranque del mapa de componentes (infraestructura local primero) y corre `(cd infra && terraform init -backend=false && terraform -chdir=modules/orders_backend init -backend=false && terraform validate && terraform -chdir=modules/orders_backend validate) && (cd client && flutter pub get && flutter analyze)` desde la raiz: mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `(cd infra && terraform init -backend=false && terraform -chdir=modules/orders_backend init -backend=false && terraform validate && terraform -chdir=modules/orders_backend validate) && (cd client && flutter pub get && flutter analyze)` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Configuración Inicial de Terraform**: Tabla de pedidos y bucket de artefactos declarados como código de Terraform y verificados con un proveedor simulado.
- **Fase 2 — Despliegue de Recursos de Infraestructura**: Función Lambda de pedidos, API HTTP con la ruta POST /orders y permiso de invocación de mínimo privilegio, declarados como código y verificados con plan y apply simulados.
- **Fase 3 — Verificación y Optimización de la Infraestructura**: Alarma de latencia p95 declarada como código y cliente Flutter de verificación del contrato POST /orders, con umbrales, respuestas y fallos observables.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `infra/modules/orders_backend/persistence_orders_table.tf` — La pieza p1 (modelado de persistencia y validación de infraestructura, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `infra/modules/orders_backend/artifacts_lambda_bucket.tf` — La pieza p2 (configuración segura y parametrización de recursos, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `infra/modules/orders_backend/compute_orders_api_function.tf` — La pieza p3 (configuración reproducible de cómputo serverless, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `infra/modules/orders_backend/api_orders_http_api.tf` — La pieza p4 (exposición segura de una API HTTP, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `infra/modules/orders_backend/api_orders_lambda_permission.tf` — La pieza p5 (autorización de mínimo privilegio entre recursos, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `infra/modules/orders_backend/observability_orders_latency_alarm.tf` — La pieza p6 (observabilidad y definición de presupuestos de latencia, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `client/lib/orders/data/orders_api_client.dart` — La pieza p7 (integración desde Flutter y mapeo aislado de errores, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración Inicial de Terraform | modelado de persistencia y validación de infraestructura | `infra/modules/orders_backend/persistence_orders_table.tf:aws_dynamodb_table.orders` | Un plan con proveedor simulado declara la tabla de pedidos y el bucket de artefactos con las propiedades de seguridad y etiquetas esperadas.; Un nombre inválido de tabla o bucket detiene la validación con un error explícito y no declara el recurso afectado. | `infra/tests/acceptance/f1.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f1 — Configuración Inicial de Terraform | configuración segura y parametrización de recursos | `infra/modules/orders_backend/artifacts_lambda_bucket.tf:aws_s3_bucket.lambda_artifacts` | Un plan con proveedor simulado declara la tabla de pedidos y el bucket de artefactos con las propiedades de seguridad y etiquetas esperadas.; Un nombre inválido de tabla o bucket detiene la validación con un error explícito y no declara el recurso afectado. | `infra/tests/acceptance/f1.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Despliegue de Recursos de Infraestructura | configuración reproducible de cómputo serverless | `infra/modules/orders_backend/compute_orders_api_function.tf:aws_lambda_function.orders_api` | El plan y apply simulados declaran la Lambda con la tabla de pedidos en su entorno, la API HTTP con POST /orders integrada a la función y un permiso limitado al ARN de esa API.; Un runtime o timeout inválido, una combinación de CORS con credenciales y origen comodín, o un source_arn comodín impiden crear el recurso correspondiente.; No se incorporan credenciales cloud ni se ejecutan llamadas de red durante la verificación. | `infra/tests/acceptance/f2.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Despliegue de Recursos de Infraestructura | exposición segura de una API HTTP | `infra/modules/orders_backend/api_orders_http_api.tf:aws_apigatewayv2_api.orders` | El plan y apply simulados declaran la Lambda con la tabla de pedidos en su entorno, la API HTTP con POST /orders integrada a la función y un permiso limitado al ARN de esa API.; Un runtime o timeout inválido, una combinación de CORS con credenciales y origen comodín, o un source_arn comodín impiden crear el recurso correspondiente.; No se incorporan credenciales cloud ni se ejecutan llamadas de red durante la verificación. | `infra/tests/acceptance/f2.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Despliegue de Recursos de Infraestructura | autorización de mínimo privilegio entre recursos | `infra/modules/orders_backend/api_orders_lambda_permission.tf:aws_lambda_permission.orders_api_gateway` | El plan y apply simulados declaran la Lambda con la tabla de pedidos en su entorno, la API HTTP con POST /orders integrada a la función y un permiso limitado al ARN de esa API.; Un runtime o timeout inválido, una combinación de CORS con credenciales y origen comodín, o un source_arn comodín impiden crear el recurso correspondiente.; No se incorporan credenciales cloud ni se ejecutan llamadas de red durante la verificación. | `infra/tests/acceptance/f2.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Verificación y Optimización de la Infraestructura | observabilidad y definición de presupuestos de latencia | `infra/modules/orders_backend/observability_orders_latency_alarm.tf:aws_cloudwatch_metric_alarm.orders_api_latency` | El plan simulado configura una alarma de latencia p95 con umbral, periodo y dimensiones explícitos, y rechaza umbrales no positivos.; Las pruebas del cliente Flutter cubren una creación exitosa, una respuesta 400 y un timeout utilizando un transporte falso, sin red ni credenciales.; La fase produce evidencia para decidir ajustes de rendimiento y no presenta un despliegue exitoso como prueba de optimización. | `infra/tests/acceptance/f3.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Verificación y Optimización de la Infraestructura | integración desde Flutter y mapeo aislado de errores | `client/lib/orders/data/orders_api_client.dart:OrdersApiClient` | El plan simulado configura una alarma de latencia p95 con umbral, periodo y dimensiones explícitos, y rechaza umbrales no positivos.; Las pruebas del cliente Flutter cubren una creación exitosa, una respuesta 400 y un timeout utilizando un transporte falso, sin red ni credenciales.; La fase produce evidencia para decidir ajustes de rendimiento y no presenta un despliegue exitoso como prueba de optimización. | `client/test/acceptance/f3_test.dart` | `cd client && flutter test test/acceptance/f3_test.dart` |

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Lo que falta y tenes que completar

Referencias no verificadas para: .dart, .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### 1. Boilerplate del stack (1)

Sin esto el proyecto no compila ni arranca. **Es tu trabajo crearlo**, y no toca nada de lo pedagogico: es andamiaje del stack.

- [ ] **infra/README.md** — Sin README el candidato no sabe que recursos define el modulo ni como validarlo localmente.

### 2. Referencias colgando (1)

Salieron de un analisis estatico del codigo que SI esta en el repo. Cada una rompe la compilacion:

- [ ] `client/test/acceptance/f3_test.dart` — `OrdersTransportRequest.toJson`
      Se invoca `toJson` sobre `OrdersTransportRequest`, pero esa clase no declara ese metodo. Agregalo con su implementacion real, o usa uno de los que si declara.

### Presentes (28)

- `infra/environments/dev/terraform.tfvars`
- `infra/outputs.tf`
- `infra/main.tf`
- `infra/versions.tf`
- `infra/providers.tf`
- `infra/modules/orders_backend/variables.tf`
- `infra/modules/orders_backend/persistence_orders_table.tf`
- `infra/modules/orders_backend/artifacts_lambda_bucket.tf`
- `infra/modules/orders_backend/compute_orders_api_function.tf`
- `infra/modules/orders_backend/api_orders_http_api.tf`
- `infra/modules/orders_backend/api_orders_lambda_permission.tf`
- `infra/modules/orders_backend/observability_orders_latency_alarm.tf`
- `infra/tests/acceptance/f1.tftest.hcl`
- `infra/tests/acceptance/f2.tftest.hcl`
- `infra/tests/acceptance/f3.tftest.hcl`
- `infra/variables.tf`
- `client/lib/main.dart`
- `client/pubspec.yaml`
- `client/analysis_options.yaml`
- `client/lib/orders/domain/ports/orders_transport.dart`
- `client/lib/orders/domain/models/orders_api_config.dart`
- `client/lib/orders/domain/models/order_item.dart`
- `client/lib/orders/domain/models/create_order_request.dart`
- `client/lib/orders/domain/models/order_receipt.dart`
- `client/lib/orders/domain/models/order_failure.dart`
- `client/lib/orders/data/orders_api_client.dart`
- `client/test/acceptance/f3_test.dart`
- `client/lib/android/app/src/main/AndroidManifest.xml`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `infra` (presente)
- `infra/modules/orders_backend` (presente)
- `infra/environments/dev` (presente)
- `client` (presente)
- `client/lib/orders/data` (presente)
- `client/lib/orders/domain/models` (presente)
- `client/lib/orders/domain/ports` (presente)
- `client/lib` (presente)

## Verificacion

```bash
(cd infra && terraform init -backend=false && terraform -chdir=modules/orders_backend init -backend=false && terraform validate && terraform -chdir=modules/orders_backend validate) && (cd client && flutter pub get && flutter analyze)
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- Cada componente vive en su carpeta: instala y compila dentro de ella, y no muevas archivos entre componentes.
- Respeta los contratos entre componentes (endpoints, topics) tal como estan declarados en el mapa de componentes.
- El patron es **Root module por entorno que compone un módulo reutilizable orders_backend, con un archivo .tf por pieza de infraestructura, variables validadas y precondiciones por recurso**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter Movil, Especialidad Desarrollador, Tecnología Flutter, Senior L2
- Brecha que el reto ataca: Aprovisionar infraestructura con Terraform para la app movil
- Mision: Desplegar la API de la app de pedidos

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
