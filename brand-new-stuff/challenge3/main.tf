provider "aws" {
  region = "us-east-2"
}

module "dbServer" {
  source = "./dbServer"
}

module "security_groups" {
  source = "./securityGroups"
}

module "webServer" {
  source = "./webServer"
  securityGroup = module.security_groups.securityGroup
}