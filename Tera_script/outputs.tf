output "vpc_id" {
  value = module.vpc.vpc_id
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "api_invoke_url" {
  value = module.apigw.invoke_url
}


