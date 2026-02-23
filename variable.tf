variable "common_tags" {
  type = map(string)
  default = {
    "Environment" = "Dev"
    "Terrform"    = "True"
    "Project"     = "Garuda"
  }
}

variable "ingress_to_port" {
  default = 22
  type    = number
}

variable "ingress_from_port" {
  default = 22
  type    = number
}

variable "ingress_protocol" {
  type    = string
  default = "tcp"
}

variable "ingress_cidr" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}



variable "instance_type" {
  default = "t3.micro"
}


# variable "ami_id" {
#   default = "ami-0220d79f3f480ecf5"
# }

variable "instance_name" {
  type    = list(string)
  default = ["mysql", "backend", "frontend"]
}


variable "project" {
  default = "garuda"
}

# variable "domain_name" {
#   default = "practice-garuda.com"
# }

variable "environment" {
  default = "prod"
}