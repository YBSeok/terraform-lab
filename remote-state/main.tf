terraform {
  backend "s3" {
    bucket = "terraform-soberyl"
    key = "remote-state"
    region ="ap-northeast-2"
    encrypt      = true
    use_lockfile = true
  }
}


provider "aws" {
  region = "ap-northeast-2"
}