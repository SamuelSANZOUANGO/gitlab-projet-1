terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
provider "aws" {
    region = "xxxxxxx"
    access_key    = "xxxxxx" # Replace with your own access key
    secret_key    = "xxxxxx" # Replace with your own secret key
}

module "services" {
  source = "./modules/services"
  aws_sg = "docker"

}
module "docker" {
  source         = "./modules/docker"
  aws_ami        = "ami-xxxxxxxxxx" #Image with Docker && Docker-compose
  aws_sg         = module.services.output_sg_name
  aws_common_tag = "docker"
  aws_key_file   = var.aws_key
  aws_number     = var.number
}