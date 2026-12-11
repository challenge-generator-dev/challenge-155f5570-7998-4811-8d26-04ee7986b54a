# Despliegue de Infraestructura con Terraform para Aplicación Móvil

Aprovisiona con Terraform los recursos que consume la aplicacion movil. El dominio es una aplicación móvil de pedidos. Los recursos incluyen servidores, bases de datos y servicios de almacenamiento. La aplicación debe ser desplegada en un entorno de pruebas.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo para el backend de una app movil |
| **Nivel** | senior-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y verificar que compila y arranca antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Flutter/Dart SDK · Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y compila ejecutando `(cd infra && terraform init -backend=false && terraform -chdir=modules/orders_backend init -backend=false && terraform validate && terraform -chdir=modules/orders_backend validate) && (cd client && flutter pub get && flutter analyze)` en la raíz del repositorio.
- Confirma que el comando termina sin errores: el proyecto arranca y sus pruebas corren.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** El proyecto compila/arranca sin errores con `(cd infra && terraform init -backend=false && terraform -chdir=modules/orders_backend init -backend=false && terraform validate && terraform -chdir=modules/orders_backend validate) && (cd client && flutter pub get && flutter analyze)`.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración Inicial de Terraform

**Objetivo:** Configurar el entorno de Terraform para el despliegue de la infraestructura.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Materializa la preparación mediante las piezas p1 y p2, cada recurso en su propio archivo .tf; no se evalúan instaladores, comandos de CLI, bloques provider o backend.
- Parametriza nombres y entorno, y ejecuta los cuatro casos de f1 para demostrar tanto la configuración válida como los fallos por nombres inválidos.

**Entregable:** Tabla de pedidos y bucket de artefactos declarados como código de Terraform y verificados con un proveedor simulado.

<details>
<summary>Pistas de conocimiento</summary>

- Revisa la documentación de Terraform para asegurarte de que todas las configuraciones son correctas.
- Utiliza variables de entorno para manejar configuraciones sensibles.

</details>

### Fase 2: Despliegue de Recursos de Infraestructura

**Objetivo:** Desplegar los recursos de infraestructura necesarios para la aplicación móvil.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Reinterpreta desplegar como la implementación reproducible de p3, p4 y p5 en archivos .tf independientes, conectados mediante entradas compartidas; no se requiere una cuenta real ni un apply contra AWS.
- Demuestra primero el recorrido válido y después los fallos por runtime o timeout inválido, CORS inseguro y source_arn comodín; el entregable incluye esas evidencias y no una afirmación de despliegue real.

**Entregable:** Función Lambda de pedidos, API HTTP con la ruta POST /orders y permiso de invocación de mínimo privilegio, declarados como código y verificados con plan y apply simulados.

<details>
<summary>Pistas de conocimiento</summary>

- Revisa los logs de Terraform para asegurarte de que no hay errores durante el despliegue.
- Utiliza herramientas de monitoreo para verificar la disponibilidad de los recursos.

</details>

### Fase 3: Verificación y Optimización de la Infraestructura

**Objetivo:** Verificar y optimizar la infraestructura desplegada para asegurar un rendimiento óptimo.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Convierte la optimización en evidencia medible mediante p6 y p7; no afirmes que Terraform ejecuta pruebas de carga ni que un apply demuestra por sí solo un rendimiento óptimo.
- Aísla el proveedor AWS y el puerto OrdersTransport, ejecuta los cinco casos de f3 y utiliza la latencia y los fallos observados como criterio para cualquier ajuste posterior de la configuración de p3.

**Entregable:** Alarma de latencia p95 declarada como código y cliente Flutter de verificación del contrato POST /orders, con umbrales, respuestas y fallos observables.

<details>
<summary>Pistas de conocimiento</summary>

- Utiliza herramientas de rendimiento y disponibilidad para verificar la infraestructura.
- Revisa la documentación de los proveedores de servicios para identificar mejores prácticas de optimización.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y para qué se utiliza en este reto?
- **paraQueSirve**: ¿Para qué sirve desplegar la infraestructura con Terraform en este contexto?
- **comoSeUsa**: ¿Cómo se usa Terraform para desplegar la infraestructura en este reto?
- **erroresComunes**: ¿Cuáles son los errores comunes al desplegar infraestructura con Terraform y cómo se solucionan?
- **queDecisionesImplica**: ¿Qué decisiones implica el despliegue de infraestructura con Terraform en este reto?

## Criterios de Evaluacion

- Configuración inicial de Terraform realizada correctamente.
- Despliegue de recursos de infraestructura con Terraform.
- Verificación y optimización de la infraestructura desplegada.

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

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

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

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
(cd infra && terraform init -backend=false && terraform -chdir=modules/orders_backend init -backend=false && terraform validate && terraform -chdir=modules/orders_backend validate) && (cd client && flutter pub get && flutter analyze)
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
