###cloud vars

/*variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}*/

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}
/*variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}*/

variable "sa_name" {
    type = object({
      name = string
      role = string 
    })
  description = "username service account"
}
variable "bucket" {
    type = object({
      id_length  = number
      prefix     = string
      max_size   = number
      vers_enabled = bool
    })
}
