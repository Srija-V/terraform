variable "cidr_block" {
    description = "Range for CIDR block"
    type = string
  
}

variable "av_zone" {
  description = "Availability zones"
  type = list(string)
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDR values"
  type = list(string)
  
}
variable "private_subnet_cidrs" {
  description = "Private subnet CIDR values"
  type = list(string)
  
}

variable "cluster_name" {
  description = "Cluster name"
  type = string
  
}