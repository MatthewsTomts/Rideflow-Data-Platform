# Os outputs expõem informações relevantes para visualização sem precisar verificar os arquivos

output "postgres_container" {
  value = docker_container.postgres.name
}

output "postgres_connection" {
  value = "postgres://${var.postgres_user}@localhost:${var.postgres_port}/${var.postgres_db}"
}

output "postgres_network" {
  value = docker_network.rideflow.name
}
