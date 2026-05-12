/*data "terraform_remote_state" "vm" {
  backend = "local"
  config = {
    path = "../terraform.tfstate"
  }
}*/

data "terraform_remote_state" "vm" {
  backend = "s3"

  config = {
    bucket = "dops-tfstate"
    key    = "hw-05/terraform.tfstate"
    region = "ru-central1a"
    use_lockfile = true

    access_key = var.access_key
    secret_key = var.secret_key

    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }

    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}

locals {
  vpc_name = data.terraform_remote_state.vm.outputs.vpc_cloud_net  
  network = data.terraform_remote_state.vm.outputs.subnet.network

}

/*Создаем переменную в которую пробрасываем public key ssh с использованием дополнительной 
функцией pathexpand для определениия полного пути по ~, будем указывать в metadata instance */
locals {
  vms_ssh_public_root_key = file(pathexpand("~/.ssh/id_ed25519.pub"))
}