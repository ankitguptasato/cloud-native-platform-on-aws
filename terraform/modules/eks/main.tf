resource "aws_eks_cluster" "this" {
  name     = "${var.project_name}-eks"
  role_arn = var.eks_cluster_role_arn

  vpc_config {
    subnet_ids         = var.private_subnet_ids
    security_group_ids = [var.eks_cluster_sg_id]
  }

  depends_on = [
    var.eks_cluster_role_arn
  ]
}

resource "aws_eks_node_group" "this" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "${var.project_name}-nodes"

  node_role_arn = var.eks_node_role_arn

  subnet_ids = var.private_subnet_ids

  scaling_config {
    desired_size = 2
    min_size     = 2
    max_size     = 4
  }

  instance_types = ["t3.micro"]

  capacity_type = "ON_DEMAND"
}