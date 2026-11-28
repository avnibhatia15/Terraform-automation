
terraform {
  backend "s3" {
    bucket       = "terraform-jenkins-lab-28112026"
    key          = "dev/terraform.tfstate"
    region       = "ap-south-1"
    profile      = "terraform-lab"
    encrypt      = true
    use_lockfile = true
  }
}
