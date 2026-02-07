variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-east-1"
}

variable "zone_name" {
  description = "Existing Route53 hosted zone name."
  type        = string
  default     = "aws.programistich.com"
}

variable "ssh_cidr" {
  description = "CIDR allowed to connect over SSH."
  type        = string
  default     = "176.104.17.218/32"
}

variable "instance_type" {
  description = "EC2 instance type for both servers."
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "Name for generated AWS key pair."
  type        = string
  default     = "devops-hw-generated-key"
}
