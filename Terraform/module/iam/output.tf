

output "eks_cluster_role_name" {
  description = "Name of the EKS Cluster IAM Role"
  value       = aws_iam_role.cluster_role.name
}

output "eks_cluster_role_arn" {
  description = "ARN of the EKS Cluster IAM Role"
  value       = aws_iam_role.cluster_role.arn
}



output "worker_node_role_name" {
  description = "Name of the Worker Node IAM Role"
  value       = aws_iam_role.node_role.name
}

output "worker_node_role_arn" {
  description = "ARN of the Worker Node IAM Role"
  value       = aws_iam_role.node_role.arn
}


output "external_dns_role_name" {
  description = "IAM Role Name used by External DNS Service Account"
  value       = aws_iam_role.external_dns_sa.name
}

output "external_dns_role_arn" {
  description = "IAM Role ARN used by External DNS Service Account"
  value       = aws_iam_role.external_dns_sa.arn
}


output "external_dns_policy_arn" {
  description = "IAM Policy ARN for External DNS"
  value       = aws_iam_policy.external_dns_policy.arn
}



output "alb_controller_role_name" {
  description = "IAM Role Name used by AWS Load Balancer Controller"
  value       = aws_iam_role.alb_controller_sa.name
}

output "alb_controller_role_arn" {
  description = "IAM Role ARN used by AWS Load Balancer Controller"
  value       = aws_iam_role.alb_controller_sa.arn
}