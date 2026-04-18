

output "eks_cluster_name" {
  description = "Name of the EKS Cluster"
  value       = aws_eks_cluster.cluster.name
}

output "eks_cluster_arn" {
  description = "ARN of the EKS Cluster"
  value       = aws_eks_cluster.cluster.arn
}

output "eks_cluster_endpoint" {
  description = "API Server endpoint of EKS cluster"
  value       = aws_eks_cluster.cluster.endpoint
}

output "eks_cluster_version" {
  description = "Kubernetes version running on EKS cluster"
  value       = aws_eks_cluster.cluster.version
}


output "node_group_name" {
  description = "EKS worker node group name"
  value       = aws_eks_node_group.worker_node.node_group_name
}

output "node_group_arn" {
  description = "ARN of the worker node group"
  value       = aws_eks_node_group.worker_node.arn
}



output "cluster_security_group_id" {
  description = "Security Group ID used by EKS Control Plane"
  value       = aws_security_group.cluster_sg.id
}

output "node_security_group_id" {
  description = "Security Group ID used by worker nodes"
  value       = aws_security_group.node_sg.id
}


output "worker_launch_template_id" {
  description = "Launch template used by worker nodes"
  value       = aws_launch_template.worker_template.id
}


output "eks_log_group_name" {
  description = "CloudWatch log group for EKS cluster"
  value       = aws_cloudwatch_log_group.eks_log.name
}

output "oidc_issuer_url" {
      description = "OIDC Issuer URL for IAM Roles for Service Accounts"
  value = aws_eks_cluster.cluster.identity[0].oidc[0].issuer
}

output "eks_cluster_certificate_authority" {
  description = "Certificate authority data for the cluster"
  value       = aws_eks_cluster.cluster.certificate_authority[0].data
}