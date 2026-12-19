mock_provider "aws" {}

run "verify_vpc_configuration" {
  command = plan

  variables {
    db_password = "TestOnly-Password123!"
  }

  assert {
    condition     = output.vpc_cidr == "10.0.0.0/16"
    error_message = "VPC CIDR does not match the expected value."
  }
}