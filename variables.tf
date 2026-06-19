variable "aws_region" {
  type        = string
  description = "The target AWS Region for deployment"
  default     = "us-east-1"
}

variable "project_name" {
  type        = string
  description = "Project name used for naming resources"
  default     = "enterprise-core"
}

variable "environment" {
  type        = string
  description = "Deployment environment stage"
  default     = "production"
}

variable "vpc_cidr" {
  type        = string
  description = "Base CIDR block for the VPC"
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for Public Subnets (Must match AZ count)"
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for Private Subnets (Must match AZ count)"
  default     = ["10.0.10.0/24", "10.0.11.0/24"]
}

variable "container_port" {
  type        = number
  description = "Port exposed by the container application"
  default     = 80
}

variable "cpu_units" {
  type        = string
  description = "Fargate Task CPU allocation (256 = 0.25 vCPU)"
  default     = "256"
}

variable "memory_units" {
  type        = string
  description = "Fargate Task Memory allocation (512 = 0.5 GB)"
  default     = "512"
}