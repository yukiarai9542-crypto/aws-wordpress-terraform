# AWS WordPress Infrastructure

EC2 + Nginx + PHP8.3 + MySQL + WordPressの構成をTerraformで管理します。

## 構成
- EC2 (t2.micro) - Ubuntu 24.04 LTS
- Nginx + PHP8.3-FPM
- MySQL
- WordPress
- Route53 (astorospace.com)
- Let's Encrypt SSL証明書

## 使い方
```bash
terraform init
terraform plan
terraform apply
```

## 注意
- `terraform.tfvars` にAWSの認証情報を設定してください
- キーペア `wordpress-key` は事前に作成が必要です
