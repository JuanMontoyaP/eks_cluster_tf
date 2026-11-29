resource "aws_eks_cluster" "eks_cluster" {
  name     = local.project
  role_arn = module.cluster_role.arn

  access_config {
    authentication_mode = "API"
  }

  vpc_config {
    subnet_ids = module.vpc.public_subnet_ids
  }

  depends_on = [module.cluster_role, module.vpc]
}
