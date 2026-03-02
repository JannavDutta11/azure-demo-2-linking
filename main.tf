terraform {
  required_providers {
    tfe = {
      source  = "hashicorp/tfe"
      version = "~> 0.50"
    }
  }
}
 
provider "tfe" {}
 
data "tfe_outputs" "ws1" {
  organization = "myterraform10"   # ⚠️ replace with your org name
  workspace    = "terraform_azure_demo"
}
 
output "received_pet_name" {
  value = data.tfe_outputs.ws1.values.pet_name
sensitive = true
}
