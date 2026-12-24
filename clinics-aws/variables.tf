# ---------- Region and lab network ----------
variable "aws_region" {
  type    = string
  default = "us-west-2"
}

variable "vpc_id" {
  description = "Lab VPC-Onprem ID"
  type        = string
}

variable "vpc_cidr" {
  type    = string
  default = "10.2.0.0/16"
}

variable "internet_gateway_id" {
  description = "Existing IGW attached to the lab VPC"
  type        = string
  default     = "igw-0e309998123034c07"
}

variable "public_subnet_1_id" {
  type = string
}

variable "public_subnet_2_id" {
  type = string
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.2.200.0/24"
}

variable "private_subnet_az" {
  type    = string
  default = "us-west-2a"
}

# ---------- Access ----------
variable "admin_cidr" {
  description = "Your public IP with /32, allowed to SSH to the bastion"
  type        = string
}

variable "public_key_path" {
  type    = string
  default = "/home/student/lab-key.pub"
}

variable "key_name" {
  description = "Name of the key pair Terraform creates"
  type        = string
  default     = "lab-key"
}

# ---------- Instances ----------
variable "instance_type" {
  type    = string
  default = "t2.micro"
}

# ---------- On-prem and VPN ----------
variable "customer_gateway_ip" {
  description = "Public IPv4 of the on-prem VPN device"
  type        = string
}

variable "customer_gateway_bgp_asn" {
  type    = number
  default = 65000
}

variable "onprem_cidr" {
  type    = string
  default = "192.168.0.0/16"
}

variable "billing_cidr" {
  type    = string
  default = "192.168.10.0/24"
}

# ---------- Tagging ----------
variable "project_name" {
  type    = string
  default = "clinic-aws"
}

variable "environment" {
  type    = string
  default = "lab"
}

variable "tags" {
  description = "Extra tags applied to all resources"
  type        = map(string)
  default     = {}
}

locals {
  common_tags = merge(
    {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "terraform"
    },
    var.tags
  )
}