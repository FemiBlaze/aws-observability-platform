terraform {

  backend "s3" {

    bucket         = "blaze-observability-terraform-state"
    key            = "observability-platform/terraform.tfstate"
    region         = "eu-west-1"

    dynamodb_table = "terraform-state-lock"
    encrypt        = true

  }

}
