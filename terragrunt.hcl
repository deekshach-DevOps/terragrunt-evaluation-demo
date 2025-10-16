remote_state {
  backend = "s3"
  config = {
    bucket = "REPLACE-ME-your-terraform-state-bucket"
    key    = "${path_relative_to_include()}/terraform.tfstate"
    region = "eu-south-1"
    encrypt = true
  }
}
