locals {
  domain_name = "garuda.com"
  environment = var.environment == "prod" ? "t3.small" : "t3.micro"
}

# count and indexes will not work in locals
# local can write expressions