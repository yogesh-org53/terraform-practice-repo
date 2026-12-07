module "network" {
  source = "../../modules/network"

}
module "web" {
  source        = "../../modules/web"
  vpc           = module.network.vpc_id
  subnet        = module.network.subnet_id
  ami           = "ami-0c7632fb77f35db43"
  i_type = "t3.large"
  env           = "dev"
}