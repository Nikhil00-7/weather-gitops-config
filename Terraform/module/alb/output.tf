output "alb_service_account_id" {
   value = kubernetes_service_account_v1.alb_service_account.id 
}


output "external_dns_service_account_id" {
  value = kubernetes_service_account_v1.external_dns_service_account.id
}



