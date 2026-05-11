terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = "= 0.202.0"
    }
    template = {
      source = "hashicorp/template"
      version = "~> 2.2.0"
    }
    external ={
      source = "hashicorp/external"
      version = "~> 2.3.5"
    }
    vault = {
      source  = "hashicorp/vault"
      version = "~> 5.9.0"      # узнать версию провайдера через cat .terraform.lock.hcl
    }
    
  }
  required_version = "~>1.12.0"
}

provider "yandex" {
  #token     = var.token
  cloud_id                 = var.cloud_id
  folder_id                = var.folder_id
  zone                     = var.default_zone
  service_account_key_file = file("~/.ssh/sa_key_yc.json")
}

provider "vault" {
 address = "http://127.0.0.1:8200"
 skip_tls_verify = true
 token = var.VAULT_TOKEN
}
