

resource "aws_launch_template" "worker_template" {

  name_prefix   = "${var.application}-worker-template"
  instance_type = "t3.medium"

  vpc_security_group_ids = [
    aws_security_group.node_sg.id
  ]

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = 50
      volume_type           = "gp3"
      delete_on_termination = true
    }
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name        = "${var.application}-worker-node"
      Environment = var.environment
      Terraform   = "true"
    }
  }
}



resource "aws_cloudwatch_log_group" "eks_log" {
  name = "/aws/eks/${var.application}-cluster"
}


resource "aws_eks_cluster" "cluster" {

  name     = var.cluster_name
  role_arn = var.cluster_role_arn

  access_config {
    authentication_mode = "API"
  }

  vpc_config {
    subnet_ids              = var.private_subnets_id
    security_group_ids      = [aws_security_group.cluster_sg.id]
    endpoint_private_access = true
    endpoint_public_access  = true
  }

  enabled_cluster_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]

  lifecycle {
    prevent_destroy = true
  }

  depends_on = [
    aws_cloudwatch_log_group.eks_log
  ]
}



resource "aws_eks_node_group" "worker_node" {

  cluster_name    = aws_eks_cluster.cluster.name
  node_group_name = var.worker_node
  node_role_arn   = var.worker_node_arn
  subnet_ids      = var.private_subnets_id

  scaling_config {
    desired_size = 2
    min_size     = 2
    max_size     = 4
  }

  update_config {
    max_unavailable = 1
  }

  launch_template {
    id      = aws_launch_template.worker_template.id
    version = "$Latest"
  }

  depends_on = [
    aws_eks_addon.cni,
    aws_eks_addon.coredns,
    aws_eks_addon.proxy
  ]
}


resource "aws_eks_addon" "cni" {
  cluster_name = aws_eks_cluster.cluster.name
  addon_name   = "vpc-cni"

  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
}

resource "aws_eks_addon" "proxy" {
  cluster_name = aws_eks_cluster.cluster.name
  addon_name   = "kube-proxy"

  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
}

resource "aws_eks_addon" "coredns" {
  cluster_name = aws_eks_cluster.cluster.name
  addon_name   = "coredns"

  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
}



resource "aws_security_group" "cluster_sg" {

  name   = "eks_cluster_sg"
  vpc_id = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]

    description = "Allow all outbound traffic"
  }
}



resource "aws_security_group" "node_sg" {

  name   = "eks_node_sg"
  vpc_id = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]

    description = "Allow all outbound traffic"
  }
}


resource "aws_security_group_rule" "cluster_to_node" {

  type                     = "ingress"
  from_port                = 1025
  to_port                  = 65535
  protocol                 = "tcp"
  security_group_id        = aws_security_group.node_sg.id
  source_security_group_id = aws_security_group.cluster_sg.id
}


resource "aws_security_group_rule" "node_to_cluster" {

  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = aws_security_group.cluster_sg.id
  source_security_group_id = aws_security_group.node_sg.id
}



resource "aws_security_group_rule" "node_to_node" {

  type                     = "ingress"
  from_port                = 0
  to_port                  = 65535
  protocol                 = "tcp"
  security_group_id        = aws_security_group.node_sg.id
  source_security_group_id = aws_security_group.node_sg.id
}