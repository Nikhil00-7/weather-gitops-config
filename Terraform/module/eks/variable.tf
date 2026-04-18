variable "private_subnets_id" {
   type = list(string)
}

variable "cluster_name" {
  type = string
}

variable "cluster_role_arn" {
  type = string
}

variable "worker_node" {
 type = string
}

variable "worker_node_arn" {
  type = string
}

variable "vpc_id" {
   type = string
}

variable "application" {
  type = string
}

variable "environment" {
  type = string
}