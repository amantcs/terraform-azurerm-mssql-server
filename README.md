# Terraform Azure SQL Server Module

This Terraform module creates an Azure SQL Server and a Database.

## Usage

```hcl
module "azure_sql" {
  source = "./module/path"

  resource_group_name          = "example-resources"
  location                     = "West Europe"
  server_name                  = "example-sql-server"
  administrator_login          = "adminuser"
  administrator_login_password = "ComplexPassword123!"
  database_name                = "example-db"
  sku_name                     = "GP_S_Gen5_1"
  max_size_gb                  = 2

  tags = {
    Environment = "Dev"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| resource_group_name | The name of the resource group in which to create the Azure SQL resources. | `string` | n/a | yes |
| location | The location/region where the Azure SQL resources will be created. | `string` | n/a | yes |
| server_name | The name of the Microsoft SQL Server. | `string` | n/a | yes |
| server_version | The version for the new server. Valid values are: 2.0 (for v11 server) and 12.0 (for v12 server). | `string` | `12.0` | no |
| administrator_login | The administrator login name for the new server. | `string` | n/a | yes |
| administrator_login_password | The password associated with the administrator_login user. | `string` | n/a | yes |
| database_name | The name of the database to create. | `string` | n/a | yes |
| sku_name | Specifies the name of the SKU used by the database. | `string` | `GP_S_Gen5_1` | no |
| max_size_gb | The max size of the database in gigabytes. | `number` | `2` | no |
| tags | A mapping of tags to assign to the resource. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| server_id | The ID of the MSSQL Server. |
| server_fqdn | The fully qualified domain name of the Azure SQL Server. |
| database_id | The ID of the MSSQL Database. |
