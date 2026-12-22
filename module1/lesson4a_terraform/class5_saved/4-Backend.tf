terraform {
  backend "s3" {
    bucket       = "seir-tfstate-124118676173-michaelnyadimo"
    key          = "class5/terraform.tfstate"
    region       = "eu-west-1"
    encrypt      = true
    use_lockfile = true
  }
}
