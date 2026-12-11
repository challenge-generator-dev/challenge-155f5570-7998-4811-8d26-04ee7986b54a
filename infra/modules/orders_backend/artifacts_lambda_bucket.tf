# El bucket queda bloqueado contra destruccion y validado con las reglas DNS de
# S3 para que los artefactos de despliegue no puedan eliminarse accidentalmente.
# TODO(reto): implementa este bloque
# resource "aws_s3_bucket" "lambda_artifacts" {
# }