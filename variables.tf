variable "region" {
  description = "AWS region for the instance."
  type        = string
  default     = "us-east-2"
}

variable "identifier" {
  description = "RDS instance identifier."
  type        = string
  default     = "oracle-lab"
}

variable "instance_class" {
  description = "Instance class. Oracle needs at least db.t3.small; check current AWS support."
  type        = string
  default     = "db.t3.small"
}

variable "allocated_storage_gb" {
  description = "Storage in GB. Oracle on RDS needs at least 20."
  type        = number
  default     = 20
}

variable "master_username" {
  description = "Master user name. The password is generated and stored by AWS Secrets Manager."
  type        = string
  default     = "admin"
}

variable "vpc_security_group_ids" {
  description = "Security groups to attach. Leave empty to use the VPC default group."
  type        = list(string)
  default     = []
}

variable "db_subnet_group_name" {
  description = "DB subnet group (private subnets). Leave null to use the default."
  type        = string
  default     = null
}

variable "skip_final_snapshot" {
  description = "Set true only for throwaway labs. When false, a final snapshot is taken on destroy."
  type        = bool
  default     = false
}
