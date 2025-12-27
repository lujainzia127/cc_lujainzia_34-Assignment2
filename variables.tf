variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  validation {
    condition     = can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]+$", var.vpc_cidr_block))
    error_message = "Invalid CIDR format for VPC"
  }
}

variable "subnet_cidr_block" {
  description = "CIDR block for the subnet"
  type        = string
  validation {
    condition     = can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]+$", var.subnet_cidr_block))
    error_message = "Invalid CIDR format for Subnet"
  }
}

variable "availability_zone" {
  description = "AWS availability zone (e.g. me-central-1a)"
  type        = string
}

variable "env_prefix" {
  description = "Environment name (e.g. dev, prod)"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "public_key" {
  description = "Path to the public SSH key"
  type        = string
}

variable "private_key" {
  description = "Path to the private SSH key"
  type        = string
}

variable "backend_servers" {
  description = "List of backend servers with name and script path"
  type = list(object({
    name        = string
    script_path = string
  }))
}
