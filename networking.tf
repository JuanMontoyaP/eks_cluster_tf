module "vpc" {
  source = "git::https://github.com/JuanMontoyaP/tf_modules.git//network"

  project_name = local.project
}
