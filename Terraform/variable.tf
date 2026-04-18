variable "cluster_name" {
  type = string 
  default = "my-cluster"
}

variable "application" {
  type = string 
  default = "my-gitOps-infra"
}

variable "env" {
  type = string 
  default = "dev"
}

variable "worker_node_name" {
  type= string 
  default = "my-worker"
}
variable "node_role_name" {
   type = string 
   default = "worker_roles"
}

variable "cluster_role_name" {
  type = string 
  default = "cluster_role"
}

variable "cidr_block" {
   type = string 
   default = "10.0.0.0/16"
}