terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = "= 0.202.0"
    }
  }
  required_version = "~>1.12.0"

  backend "s3" {
    bucket = "dops-tfstate"
    key    = "hw-05/vpc/terraform.tfstate"
    region = "ru-central1-a"

    # Встроенный механизм блокировок (Terraform >= 1.6)
    # Не требует отдельной базы данных!
    use_lockfile = true

    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }

    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}


resource "yandex_vpc_network" "develop" {
  name = var.vpc_sub_name
}
resource "yandex_vpc_subnet" "develop" {
  for_each =  { 
    for key in var.subnets :
      key.zone => key
  }

  name           = "${var.vpc_sub_name}-${each.value.zone}"
  network_id     = yandex_vpc_network.develop.id
  zone           = each.value.zone
  v4_cidr_blocks = [each.value.cidr]

}