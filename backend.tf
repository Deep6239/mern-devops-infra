terraform {
  backend "s3" {
    bucket         = "mern-devops-tf-state-bucket"
    key            = "prod/terraform.tfstate"
    region         = "ap-south-1"
    # dynamodb_table = "mern-devops-tf-lock"
    use_lockfile   = true 
    encrypt        = true
  }
}