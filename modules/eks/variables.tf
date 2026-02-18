variable "cluster_name" {
    description = "For cluster name"
    type = string
}
variable "cluster_version" {
    description = "For cluster version"
    type = string
}
variable "subnet_ids"{
    description="private subnets"
    type=list(string)
}
variable "node_groups" {
    description = "node group configuration"
    type = map(object({
      instance_types = list(string),
      capacity_type=string
      scaling_config=object({
        desired_size = number,
        max_size=number,
        min_size=number
      })
    }))
  
}