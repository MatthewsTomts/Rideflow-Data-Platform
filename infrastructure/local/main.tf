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
