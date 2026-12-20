output "endpoint" {
  description = "Connection endpoint (host:port)."
  value       = aws_db_instance.oracle.endpoint
}

output "master_user_secret_arn" {
  description = "Secrets Manager ARN that holds the generated master password."
  value       = aws_db_instance.oracle.master_user_secret[0].secret_arn
}
