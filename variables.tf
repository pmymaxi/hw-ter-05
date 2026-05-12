variable "VAULT_TOKEN" {
  type      = string
  sensitive = true
}
###cloud vars

variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}


variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}

variable "vpc" {
  type = map(object({
    vpc_sub_name = string
    subnets = list(object({
      zone = string
      cidr = string
    }))
  }))
}

variable "conf_root_cl" {
  type = object({
    name                = string
    environment         = string
    vpc_network         = string
    high_availability   = bool
    version             = string
    deletion_protection = bool
    resources = object({
      resource_preset_id = string
      disk_type_id       = string
      disk_size          = number
    })
    host = list(object({
      zone             = string
      subnet_id        = optional(string)
      assign_public_ip = bool
      backup_priority  = number
      priority         = number
    }))
  })
}

variable "conf_root_db" {
  type = map(string)
}

variable "conf_root_user" {
  type = object({
    name  = string
    roles = list(string)
  })
  sensitive = true

}

# Permission to create a cluster db yandex mdb
variable "cluster_create" {
  type        = bool
  default     = false
  description = "Create cluster db"
}

# Create service account
variable "service_account" {
  type = object({
    name = string
    role = string 
  })
  
}
# Bucket
variable "create_bucket" {
  type = object({
    id_length = number
    prefix    = string
    max_size  = number
    vers_enabled = bool
  })  
}

/*
variable "val_ip" {
  type = list(string)
  description = "dkfpdfokdpskf"
  default =  ["192.168.0.1", "1.1.1.1", "127.0.0.1"] 

validation {
  condition = alltrue([ 
    for ip in var.val_ip :
    can(cidrhost("${ip}/24", 1))
    ])
  error_message = "Не верный IP"
}
}

variable "text" {
  type        = string
  description = "любаЯ строка"

  validation {
    condition =  var.text == lower(var.text)
    error_message = "Строка содержит символов верхнего регистра"
  }
}

variable "bool_test" {
    description="Who is better Connor or Duncan?"
    type = object({
        Dunkan = optional(bool)
        Connor = optional(bool)
    })

    default = {
        Dunkan = true
        Connor = true
    }

    validation {
        error_message = "There can be only one MacLeod"
        condition = ((var.bool_test.Dunkan ? 1 : 0) + (var.bool_test.Connor ? 1 : 0)) == 1
    }
}
*/