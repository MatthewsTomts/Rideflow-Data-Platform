# Os outputs expõem informações relevantes para visualização sem precisar verificar os arquivos

# PostgreSQL
output "postgres_container" {
  value = docker_container.postgres.name
}

output "postgres_connection" {
  value = "postgres://${var.postgres_user}@localhost:${var.postgres_port}/${var.postgres_db}"
}

output "postgres_network" {
  value = docker_network.rideflow.name
}

# AIStor
output "aistor_api_url" {
  value = "http://localhost:${var.aistor_api_port}"
}

output "aistor_console_url" {
  value = "http://localhost:${var.aistor_console_port}"
}

output "aistor_buckets" {
  description = "Created AIStor lakehouse buckets"

  value = {
    for name, bucket in minio_s3_bucket.lakehouse :
    name => bucket.bucket
  }
}
