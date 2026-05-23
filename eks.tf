resource "aws_eks_cluster" "this" {
  name = "mern-devops-cluster"
  role_arn = aws_iam_role.eks_cluster_role.arn
  vpc_config {
    subnet_ids = [aws_subnet.public_1.id, aws_subnet.public_2.id]
  }
  depends_on = [aws_iam_role_policy_attachment.eks_cluster_policy]
}

resource "aws_eks_node_group" "this" {
  cluster_name = aws_eks_cluster.this.name
  node_group_name = "mern-devops-nodes"
  node_role_arn = aws_iam_role.eks_node_role.arn
  subnet_ids = [aws_subnet.public_1.id, aws_subnet.public_2.id]
  scaling_config {
    desired_size = 2
    max_size = 3
    min_size = 1
  }
  instance_types = [ var.jenkins_instance_type ]
  depends_on = [ 
    aws_iam_role_policy_attachment.worker_node_policy,
    aws_iam_role_policy_attachment.cni_policy,
    aws_iam_role_policy_attachment.registry_policy
  ]
}