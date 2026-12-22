# Arquivo principal de configurações

# Definição de variáveis dentro do sistema, não alteraveis (diretamente) pelo usuário
locals {
  resource_prefix = "${var.project_name}-${var.environment}"

  common_labels = {
    project     = var.project_name
    environment = var.environment
    managed_by  = "terraform"
  }
}

# Definição da imagem, ela será mantida na máquina, após utilização do "terraform destroy"
resource "docker_image" "postgres" {
  name         = var.postgres_image
  keep_locally = true
}

# Definição da rede do docker com o driver Bridge, conectando portas internas com externas
resource "docker_network" "rideflow" {
  name   = "${local.resource_prefix}-network"
  driver = "bridge"

  dynamic "labels" {
    for_each = local.common_labels

    content {
      label = labels.key
      value = labels.value
    }
  }
}

# Definição do volume persistente para os dados do postgres
resource "docker_volume" "postgres_data" {
  name = "${local.resource_prefix}-postgres-data"

  dynamic "labels" {
    for_each = local.common_labels

    content {
      label = labels.key
      value = labels.value
    }
  }
}

# Configurações do container
resource "docker_container" "postgres" {
  name  = "${local.resource_prefix}-postgres"
  image = docker_image.postgres.image_id

  restart = "unless-stopped"

  # Variáveis de ambiente
  env = [
    "POSTGRES_DB=${var.postgres_db}",
    "POSTGRES_USER=${var.postgres_user}",
    "POSTGRES_PASSWORD=${var.postgres_password}"
  ]

  # O WAL é utilizado para logar as funções executadas no sistema
  # Importante para o sistema de CDC
  command = [
    "postgres",
        #
    "-c", "wal_level=logical",
        # Os Slots são similares a marcadores de página, mas para logs
    "-c", "max_replication_slots=10",
        # Os Senders são responsáveis por enviar os dados aos consumidores
    "-c", "max_wal_senders=10"
  ]

  ports {
    internal = 5432
    external = var.postgres_port
    ip       = "127.0.0.1"
  }

  volumes {
    volume_name    = docker_volume.postgres_data.name
    container_path = "/var/lib/postgresql/data"
  }

  # Definição de acesso a pasta do sistema para criação do banco, sem alteração internamente
  volumes {
    host_path      = abspath("${path.module}/../../database/init")
    container_path = "/docker-entrypoint-initdb.d"
    read_only      = true
  }

  networks_advanced {
    name = docker_network.rideflow.name
  }

  dynamic "labels" {
    for_each = local.common_labels

    content {
      label = labels.key
      value = labels.value
    }
  }
}
