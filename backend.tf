terraform {
  backend "s3" {
    bucket = "sports-nexus-tf-state-bucket"
    key    = "global/sports-nexus.tfstate"
    region = "ap-south-1"
  }
}
