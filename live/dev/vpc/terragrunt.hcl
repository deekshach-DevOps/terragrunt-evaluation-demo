include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../../../terraform-vpc-demo/modules/vpc"
}

inputs = {
  region          = "eu-south-1"
  name            = "deeksha-vpc-dev"
  cidr            = "10.30.0.0/16"
  azs             = ["eu-south-1a", "eu-south-1b"]
  public_subnets  = ["10.30.1.0/24", "10.30.2.0/24"]
  private_subnets = ["10.30.11.0/24", "10.30.12.0/24"]
  tags            = { Environment = "dev" }
}
