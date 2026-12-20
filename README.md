# awsautomation-rds

Terraform for an Oracle Database Standard Edition 2 instance on Amazon RDS.

## Security defaults

- **No passwords in code or state.** `manage_master_user_password = true` has AWS generate the
  master password and store it in Secrets Manager. Terraform outputs the secret's ARN, not the password.
- **Encrypted storage** (`storage_encrypted = true`).
- **Not publicly accessible.** Reach it from inside the VPC, through a VPN or a bastion host.
- **Seven days of automated backups**, and a final snapshot on destroy unless you opt out.

## Use

```bash
terraform init
terraform plan  -var 'vpc_security_group_ids=["sg-xxxxxxxx"]'
terraform apply -var 'vpc_security_group_ids=["sg-xxxxxxxx"]'
```

Read the password when you need it:

```bash
aws secretsmanager get-secret-value --secret-id "$(terraform output -raw master_user_secret_arn)" \
  --query SecretString --output text
```

Destroy when finished (RDS bills while the instance exists):

```bash
terraform destroy
```

## Notes

- Oracle on RDS needs at least `db.t3.small` and 20 GB of storage. Check current AWS support and
  pricing for your region before you apply.
- `license-included` pricing covers the Oracle license. Use `bring-your-own-license` only if you hold one.
