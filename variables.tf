variable "resource_group_name" {
  description = "The name of the resource group in which to create the Azure SQL resources."
  type        = string
}

variable "location" {
  description = "The location/region where the Azure SQL resources will be created."
  type        = string
}

variable "server_name" {
  description = "The name of the Microsoft SQL Server."
  type        = string
}

variable "server_version" {
  description = "The version for the new server. Valid values are: 2.0 (for v11 server) and 12.0 (for v12 server)."
  type        = string
  default     = "12.0"
}

variable "administrator_login" {
  description = "The administrator login name for the new server."
  type        = string
}

variable "administrator_login_password" {
  description = "The password associated with the administrator_login user."
  type        = string
  sensitive   = true
}

variable "database_name" {
  description = "The name of the database to create."
  type        = string
}

variable "sku_name" {
  description = "Specifies the name of the SKU used by the database. Examples: GP_S_Gen5_1, GP_Gen5_1, BC_Gen5_2, HS_Gen5_2."
  type        = string
  default     = "GP_S_Gen5_1"
}

variable "max_size_gb" {
  description = "The max size of the database in gigabytes."
  type        = number
  default     = 2
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}
