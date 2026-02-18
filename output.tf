output "vpc-id"{
    description="Id of vpc"
    value=aws_vpc.main.id
}

output "public_subnets"{
    description="public subnets ids"
    value = aws_subnet.public[*].id
}

output "private_subnets"{
    description="private subnets ids"
    value = aws_subnet.private[*].id
}
output "cluster-name"{
    description="Name of cluster"
    value=aws_eks_cluster.example.name
}
output "cluster-endpoint" {
  description = "Cluster endpoint"
  value = aws_eks_cluster.example.endpoint
}
output "node_group_names" {
  value = keys(aws_eks_node_group.example)
}