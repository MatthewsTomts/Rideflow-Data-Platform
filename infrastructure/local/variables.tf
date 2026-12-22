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

