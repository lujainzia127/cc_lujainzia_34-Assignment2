variable "env_prefix" {
  type        = string
  description = "Environment prefix for resource names"
}

variable "instance_name" {
  type        = string
  description = "Name of the instance"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
}

variable "availability_zone" {
  type        = string
  description = "AZ to launch instance"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID to launch instance in"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID to launch instance in"
}

variable "security_group_id" {
  type        = string
  description = "Security Group ID to associate with instance"
}

variable "public_key" {
  type        = string
  description = "Path to SSH public key file"
}

variable "script_path" {
  type        = string
  description = "Path to user data script"
}

variable "instance_suffix" {
  type        = string
  description = "Unique suffix for the instance"
}

variable "common_tags" {
  type        = map(string)
  description = "Common tags applied to resources"
}
