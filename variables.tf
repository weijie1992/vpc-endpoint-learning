variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-1"
}

variable "vpc_a_cidr" {
  description = "CIDR block for VPC A"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_a_private_subnet_cidr" {
  description = "CIDR block for VPC A private subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "vpc_b_cidr" {
  description = "CIDR block for VPC B"
  type        = string
  default     = "10.1.0.0/16"
}

variable "vpc_b_private_subnet_cidr" {
  description = "CIDR block for VPC B private subnet"
  type        = string
  default     = "10.1.1.0/24"
}
