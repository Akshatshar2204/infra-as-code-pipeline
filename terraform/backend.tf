terraform {
  backend "s3" {
    bucket               = "infra-as-code-pipeline-tfstate-828479100787"
    key                  = "terraform.tfstate"
    region               = "ap-south-1"
    encrypt              = true
    use_lockfile         = true
    workspace_key_prefix = "environment"
  }
}
