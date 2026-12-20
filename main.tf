# Oracle Database Standard Edition 2 on Amazon RDS.
# No password appears in this code or in Terraform state: AWS generates the master
# password and keeps it in Secrets Manager (manage_master_user_password).

resource "aws_db_instance" "oracle" {
  identifier     = var.identifier
  engine         = "oracle-se2"
  license_model  = "license-included"
  instance_class = var.instance_class
  db_name        = "ORCL"

  allocated_storage = var.allocated_storage_gb
  storage_type      = "gp3"
  storage_encrypted = true

  username                    = var.master_username
  manage_master_user_password = true

  publicly_accessible    = false
  vpc_security_group_ids = var.vpc_security_group_ids
  db_subnet_group_name   = var.db_subnet_group_name

  backup_retention_period    = 7
  auto_minor_version_upgrade = true
  copy_tags_to_snapshot      = true

  skip_final_snapshot       = var.skip_final_snapshot
  final_snapshot_identifier = var.skip_final_snapshot ? null : "${var.identifier}-final"

  tags = {
    purpose = "oracle-rds-lab"
  }
}
