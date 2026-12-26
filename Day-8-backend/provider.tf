provider "aws" {
    region = "ap-south-1"
    profile = "dev"
  
}

terraform {
  backend "s3" {
    bucket = "rohitcloud.space"
    region = "ap-south-1"
    key = "backend/terraform.tfstate"
    use_lockfile = true
    profile = "dev"
    shared_credentials_files = [ "/root/.aws/credentials" ]    
  }
}