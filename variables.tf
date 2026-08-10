########################################################
# VARIABLES
########################################################

variable "cluster_name" {
  description = "EKS Cluster name"
  type        = string
  default     = "my-eks-clusters"
}

variable "node_group_name" {
  description = "EKS Node group name"
  type        = string
  default     = "my-node-groups"
}

# Optional manual subnet override (defaults to [])
variable "subnet_ids" {
  description = "Subnets for EKS"
  type        = list(string)
  default     = []
}

# Optional manual security group override (defaults to [])
variable "security_group_ids" {
  description = "Security groups for EKS"
  type        = list(string)
  default     = []
}

variable "desired_size" {
  description = "Desired node count"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Max node count"
  type        = number
  default     = 3
}

variable "min_size" {
  description = "Min node count"
  type        = number
  default     = 1
}

variable "tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default = {
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}


variable "eks_access_entries" {
  description = "Map of principal ARNs to list of policy ARNs"
  type        = map(list(string))
  default = {
    "arn:aws:iam::165220828225:user/ashwini" = [
      "arn:aws:eks::aws:cluster-access-policy/AmazonEKSViewPolicy",
      "arn:aws:eks::aws:cluster-access-policy/AmazonEKSAdminPolicy"
    ],
    "arn:aws:iam::165220828225:user/Anisha" = [
    "arn:aws:eks::aws:cluster-access-policy/AmazonEKSViewPolicy"]

    # Add more principals and their policies here
  }
}