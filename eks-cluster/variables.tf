variable "tags" {
  type = map(string)
  default = {
    Environment = "production"
    Project     = "workshop-devops"
  }
}

variable "assume_role" {
  type = object({
    arn    = string
    region = string
  })

  default = {
    arn    = "arn:aws:iam::416483225978:role/workshop_devops_rule"
    region = "us-east-1"
  }
}

variable "ecr_repositories" {
  type    = list(string)
  default = ["workshop/production/frontend", "workshop/production/backend"]
}