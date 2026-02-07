# This file contains the results of the homework assignment for the DevOps course

## Task

Домен в cloudflare (не обов'язково перестворювати - можна імпортувати створений в попередньому завданні)
Hosted zone в AWS (route53) для частини домена з cloudflare
2 інстанса - з назвами  web_server та app
A чи AAAA записи в Hosted Zone для створених серверів
Зверніть увагу що на сервер web_server повенен бути доступ з усього світу по протоколам http та https
А на сервер app на порт 8080 тільки з сервера web_server
Також необхідно щоб у вас був доступ до сервера по ssh. Налаштуйте як доступ до порта 22 так і ssh ключ.

## Налаштування AWS

Перед запуском Terraform підготуйте AWS доступ:

1. Створіть IAM user (або використайте наявного) з правами на `EC2`, `VPC`, `Route53`, `KeyPair`, `Security Groups`  
2. Створіть `Access key` для цього користувача.
3. Налаштуйте AWS CLI локально:

```bash
aws configure
```

Вкажіть:

- `AWS Access Key ID`
- `AWS Secret Access Key`
- `Default region name` (використовую `us-east-1`)
- `Default output format` (`json`)

Перевірте, що креденшли працюють:

```bash
aws sts get-caller-identity
```

Підготуйте `infra/terraform.tfvars`:

```hcl
aws_region    = "us-east-1" // Регіон для розгортання інстансів та ресурсів
zone_name     = "aws.programistich.com" // Домен, для якого створюємо Hosted Zone в Route53
ssh_cidr      = "X.X.X.X/32" // Ваш публічний IP з маскою /32 для доступу по SSH
instance_type = "t3.micro"
key_pair_name = "devops-hw-generated-key" // Довільний ключ
```

## Запуск Terraform

```bash
cd infra
terraform init
terraform validate
terraform plan -out tfplan
terraform apply tfplan
terraform output
```

Результат:

- `web_fqdn = "web.aws.programistich.com"`
- `app_fqdn = "app.aws.programistich.com"`
- `web_server_public_ip` і `app_public_ip` не порожні
- `ssh_web_server` і `ssh_app` містять робочі SSH-команди

## Валідація розгортання

```bash
cd infra
terraform state list
```

Результат: `aws_instance.web_server`, `aws_instance.app`, `aws_route53_record.web`, `aws_route53_record.app`

```bash
dig +short web.aws.programistich.com
dig +short app.aws.programistich.com
```

Повертаються IP, що збігаються з `terraform output`

```bash
nc -zv web.aws.programistich.com 80
nc -zv web.aws.programistich.com 443
```

З'єднання успішне

```bash
nc -zv app.aws.programistich.com 8080
```

З'єднання неуспішне, бо порт 8080 недоступний з інтернету

```bash
ssh -i ./id_ed25519 ec2-user@98.82.28.9 "hostname"
ssh -i ./id_ed25519 ec2-user@100.53.107.112 "hostname"
```

Тестимо SSH в обидва інстанси

```bash
ssh -i ./id_ed25519 ec2-user@98.82.28.9 "nc -zv 100.53.107.112 8080"
```

З `web_server` порт `app:8080` доступний
