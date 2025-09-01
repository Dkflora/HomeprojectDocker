terraform {
  backend "s3" {
    bucket = "makasiw7backet"
    key    = "docker/terraform.tfstate"
    region = "us-east-1"
  }
}
