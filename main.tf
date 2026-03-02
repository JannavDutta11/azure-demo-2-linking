data "terraform_remote_state" "ws1" {
  backend = "remote"
 
  config = {
    organization = "myterraform10"   # your org name
    workspaces = {
      name = "terraform_azure_demo"
    }
  }
}
 
output "received_pet_name" {
  value = data.terraform_remote_state.ws1.outputs.pet_name
}
