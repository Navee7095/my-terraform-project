variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "app_subnets" { type = list(string) }
variable "db_subnets" { type = list(string) }
