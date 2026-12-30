# Arquivo de criação de variáveis

variable "project_name" {
  description = "Project Name"
  type        = string
  default     = "rideflow"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "local"
}

# PostgreSQL variables
variable "postgres_image" {
  description = "PostgreSQL Docker Image"
  type        = string
  default     = "postgres:17-alpine"
}

variable "postgres_db" {
  description = "Database name"
  type        = string
  default     = "rideflow"
}

variable "postgres_user" {
  description = "Database user"
  type        = string
  default     = "rideflow_admin"
}

variable "postgres_password" {
  description = "Local development password"
  type        = string
  sensitive   = true
}

variable "postgres_port" {
  description = "Exposed PostgreSQL port"
  type        = number
  default     = 5432
}

# AIStor variabels
variable "aistor_image" {
  description = "AIStor Docker Image"
  type        = string
  default     = "quay.io/minio/aistor/minio:latest"
}

variable "aistor_root_user" {
  description = "AIStor root user"
  type        = string
  sensitive   = true
}

variable "aistor_root_password" {
  description = "AIStor root password"
  type        = string
  sensitive   = true
}

variable "aistor_api_port" {
  description = "AIStor API Port"
  type        = number
  default     = 9000
}

variable "aistor_console_port" {
  description = "AIStor Console Port"
  type        = number
  default     = 9001
}
