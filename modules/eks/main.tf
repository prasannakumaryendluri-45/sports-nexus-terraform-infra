resource "aws_eks_cluster" "main" {
  name     = "sports-nexus-eks"
  role_arn = var.eks_role_arn

  vpc_config {
    subnet_ids = var.subnet_ids

    endpoint_public_access  = true
    endpoint_private_access = false
  }
}
resource "aws_eks_node_group" "workers" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "sports-nexus-workers"
  node_role_arn   = var.node_role_arn
  subnet_ids      = var.subnet_ids

  capacity_type = "ON_DEMAND"

  scaling_config {
    desired_size = 2
    max_size     = 3
    min_size     = 1
  }

  instance_types = ["t3.small"]

  update_config {
    max_unavailable = 1
  }

  depends_on = [
    aws_eks_cluster.main
  ]
}
