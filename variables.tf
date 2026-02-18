variable "cidr_block" {
    description = "Range for CIDR block"
    type = string
    default="10.0.0.0/16"
  
}

variable "av_zone" {
  description = "Availability zones"
  type = list(string)
  default = [ 
    "eu-north-1a",
    "eu-north-1b"
   ]
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDR values"
  type = list(string)
  default=["10.0.1.0/24",
    "10.0.2.0/24"]
  
}
variable "private_subnet_cidrs" {
  description = "Private subnet CIDR values"
  type = list(string)
  default = [ "10.0.3.0/24",
    "10.0.4.0/24" ]
  
}

variable "cluster_name" {
  description = "Cluster name"
  type = string
  default="my-eks"
  
}
variable "cluster_version" {
  description = "Cluster version"
  type = string
  default="1.31"
  
}
variable "node_groups" {
  description = "Node group configuration"

  type = map(object({
    instance_types = list(string)
    capacity_type  = string
    scaling_config = object({
      desired_size = number
      max_size     = number
      min_size     = number
    })
  }))

  default = {
    general = {
      instance_types = ["t3.medium"]
      capacity_type  = "ON_DEMAND"

      scaling_config = {
        desired_size = 2
        max_size     = 3
        min_size     = 1
      }
    }

    spot = {
      instance_types = ["t3.large"]
      capacity_type  = "SPOT"

      scaling_config = {
        desired_size = 1
        max_size     = 4
        min_size     = 1
      }
    }
  }
}


