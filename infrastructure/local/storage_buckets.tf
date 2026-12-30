locals {
  aistor_buckets = toset([
    "bronze",
    "silver",
    "gold"
  ])
}

resource "minio_s3_bucket" "lakehouse" {
  for_each = local.aistor_buckets

  bucket = "${local.resource_prefix}-${each.value}"

  acl           = "private"
  force_destroy = false

  depends_on = [
    docker_container.aistor
  ]
}
