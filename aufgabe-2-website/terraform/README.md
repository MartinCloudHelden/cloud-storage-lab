# Aufgabe 2 — Terraform-Variante

Die gleiche Aufgabe wie Click-Ops, nur als Code beschrieben.

Diese Variante ist deutlich umfangreicher als Aufgabe 1 — ihr lernt hier **sechs verschiedene Ressourcen-Typen** kennen, die zusammen ein funktionierendes S3-Hosting ergeben.

## Was Terraform anlegt

| Ressource | Wofür |
|---|---|
| `aws_s3_bucket` | der Bucket selbst |
| `aws_s3_bucket_public_access_block` | erlaubt Public Access (alle 4 Schutz-Toggles aus) |
| `aws_s3_bucket_policy` | erlaubt Lese-Zugriff aus dem Internet |
| `aws_s3_bucket_website_configuration` | macht den Bucket zur Website |
| `aws_s3_object` | lädt `index.html` hoch |

Beachtet die **Reihenfolge** in `main.tf` — Terraform versteht aus den Referenzen selbst, dass z.B. die Policy nach dem Bucket angelegt werden muss. Aber die Public-Access-Block-Settings müssen _vor_ der Policy gesetzt sein, sonst lehnt AWS die Policy ab.

## Schritte

1. In dieses Verzeichnis (`terraform/`) wechseln
2. `terraform.tfvars.example` zu `terraform.tfvars` kopieren und Bucket-Namen eintragen
3. Exportiert die AWS Credentials mit `export AWS_ACCESS_KEY_ID=XXX; export AWS_SECRET_ACCESS_KEY=YYY;`
4. `terraform init`
5. `terraform plan` — kurz prüfen, was angelegt wird
6. `terraform apply` — mit `yes` bestätigen
7. `terraform output website_url` — eure Website-URL
8. Im Browser aufrufen

## Aufräumen

```bash
terraform destroy
```

Funktioniert sauber, weil `force_destroy = true` am Bucket gesetzt ist. **In Produktion niemals so machen** — das macht den Bucket gegen versehentliches Löschen wehrlos.

## Files in diesem Verzeichnis

- `versions.tf` — Terraform- und Provider-Versionen
- `variables.tf` — Inputs (Bucket-Name, Region)
- `main.tf` — die eigentliche Infrastruktur
- `outputs.tf` — Bucket-Name + Website-URL
- `terraform.tfvars.example` — Vorlage
