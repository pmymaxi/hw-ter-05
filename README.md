## Домашнее задание к занятию «Использование Terraform в команде»

### Задание 1
STDOUT при выполнении проверок c использованием tflint и checkov

### ❯ tflint
####  check 1 
```
Warning: [Fixable] Interpolation-only expressions are deprecated in Terraform v0.12.14 (terraform_deprecated_interpolation)

  on main.tf line 51:
  51:           subnet_id = module.vpc["${var.conf_root_cl.vpc_network}"].subnet_id["${var.conf_root_cl.vpc_network}-${p.zone}"]

Reference: https://github.com/terraform-linters/tflint-ruleset-terraform/blob/v0.14.1/docs/rules/terraform_deprecated_interpolation.md
```

> ["${var.conf_root_cl.vpc_network}"] - ранее нужно было использовать ковычки 
> В Terraform версии 0.12.0 было внесено несколько изменений в язык Terraform, в том числе в синтаксис выражений, ограничений типов, ключевых слов и ссылок. 
> Теперь эти элементы не нужно заключать в кавычки или использовать для их интерполяции. В Terraform версии 0.11 эти элементы нужно было заключать в кавычки, 
> потому что базовый язык не позволял представить их иначе, а в Terraform версии 0.12 их можно использовать без кавычек для улучшения читаемости.

####  check 2
```
Warning: Missing version constraint for provider "local" in `required_providers` (terraform_required_providers)

  on outputs.tf line 18:
  18: data "local_file" "cluster_info" {

Reference: https://github.com/terraform-linters/tflint-ruleset-terraform/blob/v0.14.1/docs/rules/terraform_required_providers.md
```

> Не указал версию local провайдера в блоке terraform required_providers (source and version)


####  check 3
```
Warning: [Fixable] Interpolation-only expressions are deprecated in Terraform v0.12.14 (terraform_deprecated_interpolation)

  on outputs.tf line 42:
  42:     always_run = "${timestamp()}"

Reference: https://github.com/terraform-linters/tflint-ruleset-terraform/blob/v0.14.1/docs/rules/terraform_deprecated_interpolation.md
```

> В Terraform версии 0.12 представлен новый синтаксис интерполяции, но для обеспечения совместимости по-прежнему поддерживается старый синтаксис интерполяции в стиле версии 0.11
> ${var.name} - устарело; var.name - теперь


####  check 4
```
Warning: [Fixable] variable "vm_web_name" is declared but not used (terraform_unused_declarations)

  on variables.tf line 50:
  50: variable "vm_web_name" {

Reference: https://github.com/terraform-linters/tflint-ruleset-terraform/blob/v0.14.1/docs/rules/terraform_unused_declarations.md

Warning: [Fixable] variable "vm_db_name" is declared but not used (terraform_unused_declarations)

  on variables.tf line 57:
  57: variable "vm_db_name" {
```

> Terraform игнорирует переменные и локальные переменные, которые не используются. Он обновляет объявленные источники данных независимо от того, используются они или нет. Однако переменные, на которые нет ссылок, и псевдонимы провайдеров, скорее всего, указывают либо на ошибку (и на них нужно ссылаться), либо на удаленный код (и их нужно удалить).


####  check 5
```
Warning: Module source "git::https://github.com/udjin10/yandex_compute_instance.git?ref=main" uses a default branch as ref (main) (terraform_module_pinned_source)

  on main.tf line 5:
   5:   source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=main" # В var не добавляем так как источник должен быть определен заранее

Reference: https://github.com/terraform-linters/tflint-ruleset-terraform/blob/v0.14.1/docs/rules/terraform_module_pinned_source.md
```

> Terraform позволяет получать модули из репозиториев системы управления версиями. Если вы не укажете конкретную версию, необходимая вам зависимость может привести к неожиданным критическим изменениям. Чтобы этого избежать, всегда указывайте конкретную версию для извлечения. Указываем в ссылке конкрутеую версию tag или commit, я укажу commit. 
> commit - 4421e3a = git::https://github.com/udjin10/yandex_compute_instance.git?ref=4421e3a
> tag - 1.0.0 = git::https://github.com/udjin10/yandex_compute_instance.git?ref=1.0.0

### ❯ checkov
```
By Prisma Cloud | version: 3.2.528 

terraform scan results:

Passed checks: 7, Failed checks: 0, Skipped checks: 0

Check: CKV_YC_12: "Ensure public IP is not assigned to database cluster."
        PASSED for resource: module.mdb_mysql_cluster[0].yandex_mdb_mysql_cluster.clust-mysql-hw-04
        File: /mysql/main.tf:33-64
        Calling File: /main.tf:34-71
Check: CKV_YC_1: "Ensure security group is assigned to database cluster."
        PASSED for resource: module.mdb_mysql_cluster[0].yandex_mdb_mysql_cluster.clust-mysql-hw-04
        File: /mysql/main.tf:33-64
        Calling File: /main.tf:34-71
Check: CKV_YC_19: "Ensure security group does not contain allow-all rules."
        PASSED for resource: module.mdb_mysql_cluster[0].yandex_vpc_security_group.mysql-sg
        File: /mysql/main.tf:85-112
        Calling File: /main.tf:34-71
Check: CKV_TF_1: "Ensure Terraform module sources use a commit hash"
        PASSED for resource: vm_module_external["marketing"]
        File: /vm/main.tf:2-26
        Guide: https://docs.prismacloud.io/en/enterprise-edition/policy-reference/supply-chain-policies/terraform-policies/ensure-terraform-module-sources-use-git-url-with-commit-hash-revision
Check: CKV_TF_2: "Ensure Terraform module sources use a tag with a version number"
        PASSED for resource: vm_module_external["marketing"]
        File: /vm/main.tf:2-26
        Guide: https://docs.prismacloud.io/en/enterprise-edition/policy-reference/supply-chain-policies/terraform-policies/ensure-terraform-module-sources-use-tag
Check: CKV_TF_1: "Ensure Terraform module sources use a commit hash"
        PASSED for resource: vm_module_external["analytics"]
        File: /vm/main.tf:2-26
        Guide: https://docs.prismacloud.io/en/enterprise-edition/policy-reference/supply-chain-policies/terraform-policies/ensure-terraform-module-sources-use-git-url-with-commit-hash-revision
Check: CKV_TF_2: "Ensure Terraform module sources use a tag with a version number"
        PASSED for resource: vm_module_external["analytics"]
        File: /vm/main.tf:2-26
        Guide: https://docs.prismacloud.io/en/enterprise-edition/policy-reference/supply-chain-policies/terraform-policies/ensure-terraform-module-sources-use-tag
```

### Задание 2
#### Cкриншот процесса настройки и миграции
<img width="1185" height="1349" alt="изображение" src="https://github.com/user-attachments/assets/e9d57a34-ca0e-45b4-8d18-a2a3d12b75d6" />
<img width="1248" height="2020" alt="1-1" src="https://github.com/user-attachments/assets/22058897-6fe2-42ca-b794-b0a407470693" />

#### Ответ об ошибке доступа к state

```tf
Error: Error acquiring the state lock
│ 
│ Error message: operation error S3: PutObject, https response error StatusCode: 412,
│ RequestID: 097a68e7b7e9ec75, HostID: , api error PreconditionFailed: At least one
│ of the pre-conditions you specified did not hold
│ Lock Info:
│   ID:        039006ff-7ab4-5d68-8c31-939bb1def6a2
│   Path:      dops-tfstate/hw-05/terraform.tfstate
│   Operation: OperationTypeInvalid
│   Who:       dops@dops-ubnt-home-01
│   Version:   1.12.0
│   Created:   2026-05-11 20:27:24.456655934 +0000 UTC
│   Info:      
│ 
│ 
│ Terraform acquires a state lock to protect the state from being written
│ by multiple users at the same time. Please resolve the issue above and try
│ again. For most commands, you can disable locking with the "-lock=false"
│ flag, but this is not recommended.

```
#### Принудительно разблокируйте state командой `terraform force-unlock <LOCK_ID>`

```tf
-terraform force-unlock  039006ff-7ab4-5d68-8c31-939bb1def6a2

Do you really want to force-unlock?
  Terraform will remove the lock on the remote state.
  This will allow local Terraform commands to modify this state, even though it
  may still be in use. Only 'yes' will be accepted to confirm.

  Enter a value: yes

Terraform state has been successfully unlocked!

The state has been unlocked, and Terraform commands should now be able to
obtain a new lock on the remote state.
```
 #### [Ссылка комментария PR результат анализа tflint и checkov](https://github.com/pmymaxi/hw-ter-05/pull/1)

### Задание 4

#### Скриншот проверок из terraform console при использовании validate variables
<img width="1169" height="732" alt="4" src="https://github.com/user-attachments/assets/e0af56dd-65f4-446c-9d49-8d091c8589a2" />

### Задание 5*
<img width="1374" height="638" alt="5" src="https://github.com/user-attachments/assets/f94993dc-4fd0-4abe-a243-710af0fcc0bb" />

### Задание 6*
После изучения CI/CD

### Задание 7*
Интегрированно в branch terraform-hotfix без слияния с main
