module "vpc" {
  source = "../../modules/vpc"

  project_name    = var.project_name
  vpc_cidr        = "10.0.0.0/16"

  public_subnets  = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  private_subnets = [
    "10.0.11.0/24",
    "10.0.12.0/24"
  ]

  azs = [
    "ap-northeast-1a",
    "ap-northeast-1c"
  ]
}