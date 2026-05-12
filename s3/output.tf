output "bucket_name" {
  value = yandex_storage_bucket.add_bucket.bucket
}
output "key-s3" {
    value = {
          access_key = yandex_storage_bucket.add_bucket.access_key
          secret_key = yandex_storage_bucket.add_bucket.secret_key
          }
          sensitive = true
    }


output "example_bucket" {
  value = <<EOF

  terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = "= 0.202.0"
    }
  }
  required_version = "~>1.12.0"

  backend "s3" {
    bucket = "${yandex_storage_bucket.add_bucket.bucket}"
    key    = "terraform.tfstate"
    region = "ru-central1a"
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
 
  EOF
}