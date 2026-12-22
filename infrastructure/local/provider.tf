# Define o provedor utilizado para o Terraform controlar a infraestrutura

provider "docker" {
  host = "unix:///var/run/docker.sock"
}
