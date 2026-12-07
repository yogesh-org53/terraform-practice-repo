terraform {
  backend "s3" {
    bucket       = "yogesh-terraform-bucket"
    region       = "ap-south-1"
    key          = "vpc-ec2/terraform.tfstate"
    encrypt      = true
    use_lockfile = true
    prevent_destroy= true
  }
}