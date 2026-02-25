output "vpc_id"{
    description="Id of vpc"
    value=module.vpc.vpc_id
}
output "cluster_name"{
    description="Name of cluster"
    value=module.eks.cluster_name
}
output "cluster_endpoint" {
  description = "Cluster endpoint"
  value = module.eks.cluster_endpoint
}
