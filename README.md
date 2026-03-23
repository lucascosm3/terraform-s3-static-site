# Site estático no S3 com Terraform

Sobe um site estático na AWS S3 com acesso público de leitura.

## Pré-requisitos

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.3
- [AWS CLI](https://aws.amazon.com/cli/) configurado (`aws configure`)
- Conta AWS (Free Tier funciona)

## Como usar

```bash
# 1. Clone e entre na pasta
cd s3-static-site

# 2. Copie e edite as variáveis
cp terraform.tfvars.example terraform.tfvars
# edite terraform.tfvars com seu bucket_name único

# 3. Inicializa o Terraform (baixa o provider AWS)
terraform init

# 4. Veja o que será criado
terraform plan

# 5. Cria tudo na AWS
terraform apply

# 6. A URL do site aparece no output:
# website_url = "http://meu-site-unico-123.s3-website-us-east-1.amazonaws.com"

# 7. Para destruir tudo (evitar custos)
terraform destroy
```

## Recursos criados

- `aws_s3_bucket` — bucket principal
- `aws_s3_bucket_public_access_block` — libera acesso público
- `aws_s3_bucket_website_configuration` — habilita modo site estático
- `aws_s3_bucket_policy` — policy de leitura pública
- `aws_s3_object` (x2) — faz upload do index.html e error.html

## Próximos passos

- Adicionar CloudFront (CDN + HTTPS)
- Apontar um domínio com Route 53
- Automatizar deploy com GitHub Actions
