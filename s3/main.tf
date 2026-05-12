resource "yandex_iam_service_account" "sa" {
  name = var.sa_name.name
  folder_id = var.folder_id
}

// Назначение роли сервисному аккаунту
resource "yandex_resourcemanager_folder_iam_member" "sa-admin" {
  folder_id = var.folder_id
  role      = var.sa_name.role
  member    = "serviceAccount:${yandex_iam_service_account.sa.id}"
}

// Создание статического ключа доступа
resource "yandex_iam_service_account_static_access_key" "sa-static-key" {
  service_account_id = sensitive(yandex_iam_service_account.sa.id)
  description        = "static access key for object storage"
}

resource "random_id" "uni_name" {
  byte_length = var.bucket.id_length
}

resource "yandex_storage_bucket" "add_bucket" {
  bucket = "${var.bucket.prefix}-${random_id.uni_name.hex}"
  max_size = var.bucket.max_size
  folder_id = var.folder_id
  access_key = sensitive(yandex_iam_service_account_static_access_key.sa-static-key.access_key)
  secret_key = sensitive(yandex_iam_service_account_static_access_key.sa-static-key.secret_key)

  versioning {
    enabled = var.bucket.vers_enabled
  }
}