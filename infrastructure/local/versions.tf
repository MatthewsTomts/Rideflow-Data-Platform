# Arquivo de definição de versões

terraform {
  required_version = ">= 1.9.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = ">= 4.7.0"
    }

    minio = {
      source  = "aminueza/minio"
      version = "3.48.1"
    }
  }
}
