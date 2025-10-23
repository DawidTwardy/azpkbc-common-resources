terraform {
  required_version = "~> 1.10"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.48"
    }
  }
  backend "local" {
    path = "tfstate/terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  # set your individual subscription id as env varaible
  # in your ~/.bashrc or ~/.zshrc file like this:
  # export ARM_SUBSCRIPTION_ID=<your subscription id>
}
