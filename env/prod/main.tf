module "network" {
  source = "../../modules/network"
}
module "web" {
  source        = "../../modules/web"
  vpc           = module.network.vpc_id
  subnet        = module.network.subnet_id
  ami           = "ami-0c30b7300f5fb34cd"
  i_type = "m5.large"
  env           = "prod"
}