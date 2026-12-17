 variable "environment" {
    type = string
    description = "the env type"
    default = "staging"
   
 }

variable "allowed_locations" {
    type = list(string)
    description = "list of allowed locations"
    default = [ "West Europe", "North Europe" , "East US" ]
  
}

variable "storage_account_name" {
   type= set(string)
   default = ["anbu01758","anbu5649"]
  
}