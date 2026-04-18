output "vpc_id" {
  value = aws_vpc.vpc.id 
}

output "vpc_arn" {
  value = aws_vpc.vpc.arn
}

output "aws_private_subnets_id" {
  value = aws_subnet.private_subnets[*].id
}
 
output "aws_public_subnets_id" {
   value = aws_subnet.public_subnets[*].id 
}

output "aws_private_subnets_arn" {
   value = aws_subnet.private_subnets[*].arn
}

output "aws_public_subnets_arn" {
  value = aws_subnet.public_subnets[*].arn 
}