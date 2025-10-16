include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../../../terraform-vpc-demo/modules/vpc"
}

inputs = {
  region          = "eu-south-1"
  name            = "deeksha-vpc-prod"
  cidr            = "10.40.0.0/16"
  azs             = ["eu-south-1a", "eu-south-1b"]
  public_subnets  = ["10.40.1.0/24", "10.40.2.0/24"]
  private_subnets = ["10.40.11.0/24", "10.40.12.0/24"]
  tags            = { Environment = "prod" }
}
