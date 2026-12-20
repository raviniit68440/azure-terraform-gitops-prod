variable "environment" { type = string }
variable "location" { type = string }
variable "tags" { type = map(string) }
variable "node_count" {
  type    = number
  default = 2
}
