output "access_key" {
  value = aws_iam_access_key.jenkins_key.id
}

output "secret_key" {
  value = aws_iam_access_key.jenkins_key.secret
}
