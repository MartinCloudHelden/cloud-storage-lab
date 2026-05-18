# Aufgabe 1 — Terraform-Variante

Die gleiche Aufgabe wie Click-Ops, nur als Code beschrieben.

## Was Terraform euch hier abnimmt

| Schritt | Click-Ops | Terraform |
|---|---|---|
| Bucket anlegen | 1 Formular | 1 Ressource |
| Versionierung an | 1 Toggle | 1 Ressource |
| Lifecycle-Regel | 5 Klicks | 1 Ressource |
| v1 hochladen | Upload-Dialog | 1 Ressource |

Was Terraform **nicht** macht: das "kaputt überschreiben und zurückrollen" — das macht ihr danach manuell, weil das genau der Lerneffekt ist (Versioning schützt _während_ das System läuft, nicht beim Provisioning).

## Schritte

1. In dieses Verzeichnis (`terraform/`) wechseln
2. `terraform.tfvars.example` zu `terraform.tfvars` kopieren und euren Bucket-Namen eintragen
3. Exportiert die AWS Credentials mit `export AWS_ACCESS_KEY_ID=XXX; export AWS_SECRET_ACCESS_KEY=YYY;`
4. `terraform init` — lädt das AWS Provider Plugin
5. `terraform plan` — zeigt euch, was angelegt wird (immer machen, _bevor_ ihr apply'd)
6. `terraform apply` — legt die Infrastruktur an, mit `yes` bestätigen
7. Output anschauen: `terraform output` zeigt den Bucket-Namen

> Alternativ kann man auch vor dem einzelnen Befehl die Shell-Variablen setzen, bspw: `AWS_ACCESS_KEY_ID=XXX AWS_SECRET_ACCESS_KEY=YYY terraform apply`
> Gilt dann eben nur für diesen einen Befehl!

## Danach manuell in der Console

Terraform hat euch Bucket + Versionierung + Lifecycle + die v1-Datei gegeben.
Jetzt geht ihr in die AWS Console und macht die Schritte 4–7 aus der [Click-Ops-Anleitung](../click-ops-anleitung.md):

- v2 hochladen (überschreibt v1)
- löschen (Delete Marker)
- rollback

So seht ihr beides: **wie man Infrastruktur als Code beschreibt** _und_ **wie man im Live-Betrieb damit umgeht**.

## Aufräumen

```bash
# In der Console erst alle Versionen + Delete Marker löschen (sonst kann terraform den Bucket nicht entfernen).
terraform destroy
```

> ⚠ `terraform destroy` löscht keinen Bucket, in dem noch Objekte/Versionen drin sind. Erst die Objekte raus, dann destroy.

## Files in diesem Verzeichnis

- `versions.tf` — welche Terraform- und Provider-Versionen wir brauchen
- `variables.tf` — was von außen reinkommt (Bucket-Name, Region)
- `main.tf` — die eigentliche Infrastruktur
- `outputs.tf` — was am Ende ausgegeben wird
- `terraform.tfvars.example` — Vorlage für eure persönlichen Werte
