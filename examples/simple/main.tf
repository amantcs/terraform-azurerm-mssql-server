provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "example" {
  name     = "example-resources"
  location = "West Europe"
}

resource "random_id" "server" {
  byte_length = 4
}

resource "random_password" "password" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

module "azure_sql" {
  source = "../../"

  resource_group_name          = azurerm_resource_group.example.name
  location                     = azurerm_resource_group.example.location
  server_name                  = "example-sql-server-${random_id.server.hex}"
  server_version               = "12.0"
  administrator_login          = "adminuser"
  administrator_login_password = random_password.password.result
  database_name                = "example-db"
  sku_name                     = "GP_S_Gen5_1"
  max_size_gb                  = 2

  tags = {
    Environment = "Dev"
  }
}
