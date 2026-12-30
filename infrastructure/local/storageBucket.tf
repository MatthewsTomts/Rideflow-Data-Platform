# AIStor image
resource "docker_image" "aistor" {
  name         = var.aistor_image
  keep_locally = true
}

# Persistent volume for AIStor objects
resource "docker_volume" "aistor_data" {
  name = "${local.resource_prefix}-aistor-data"

  dynamic "labels" {
    for_each = local.common_labels

    content {
      label = labels.key
      value = labels.value
    }
  }
}

# AIStor container
resource "docker_container" "aistor" {
  name  = "${local.resource_prefix}-aistor"
  image = docker_image.aistor.image_id

  restart = "unless-stopped"

  env = [
    "AISTOR_ROOT_USER=${var.aistor_root_user}",
    "AISTOR_ROOT_PASSWORD=${var.aistor_root_password}"
  ]

  command = [
    "server",
    "/data",
    "--console-address",
    ":9001",
    "--license",
    "/minio.license"
  ]

  # S3 API
  ports {
    internal = 9000
    external = var.aistor_api_port
    ip       = "127.0.0.1"
  }

  # Web Console
  ports {
    internal = 9001
    external = var.aistor_console_port
    ip       = "127.0.0.1"
  }

  volumes {
    volume_name    = docker_volume.aistor_data.name
    container_path = "/data"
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
