output "cluster_name"{
    description="Name of cluster"
    value=aws_eks_cluster.example.name
}
output "cluster_endpoint" {
  description = "Cluster endpoint"
  value = aws_eks_cluster.example.endpoint
}
output "node_group_names" {
  value = keys(aws_eks_node_group.example)
}
