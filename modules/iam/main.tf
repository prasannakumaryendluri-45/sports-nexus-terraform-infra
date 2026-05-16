resource "aws_iam_user" "jenkins" {
  name = "jenkins-user"
}

resource "aws_iam_access_key" "jenkins_key" {
  user = aws_iam_user.jenkins.name
}
