# Define o provedor utilizado para o Terraform controlar a infraestrutura

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

provider "minio" {
  minio_server   = "localhost:9000"
  minio_user     = var.aistor_root_user
  minio_password = var.aistor_root_password

  minio_region = "us-east-1"
  minio_ssl    = false
}
