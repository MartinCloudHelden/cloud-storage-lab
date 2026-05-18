# main.tf
# Eine statische Website auf S3 — komplett als Code.
#
# Reihenfolge der Ressourcen folgt der logischen Abhängigkeit:
#   1. Bucket           — die Basis
#   2. Public Access    — erlauben, dass der Bucket public werden DARF
#   3. Bucket Policy    — eintragen, dass er es jetzt IST (Lese-Zugriff fuer alle)
#   4. Website Config   — den Bucket als Webserver konfigurieren
#   5. Object           — die index.html hochladen


# 1. Der Bucket
resource "aws_s3_bucket" "website" {
  bucket = var.bucket_name

  # Erlaubt terraform destroy auch wenn Objekte drin sind.
  # NIE in Produktion verwenden — schuetzt nicht vor Versehen.
  force_destroy = true

  tags = {
    Project = "storage-lab"
    Aufgabe = "2-website"
  }
}


# 2. Public Access Block — die "Sicherung" ausschalten
#
# Jeder neue S3-Bucket hat 4 Schutzschalter, die Public Access blockieren.
# Damit unsere Bucket Policy ueberhaupt wirken kann, muessen alle 4 false sein.
#
# WARNUNG: Das ist nur in dieser Aufgabe richtig. In 99% der Faelle sollten
# alle 4 auf "true" stehen.
resource "aws_s3_bucket_public_access_block" "website" {
  bucket = aws_s3_bucket.website.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}


# 3. Bucket Policy — Lese-Zugriff aus dem Internet erlauben
#
# Wir bauen das Policy-JSON dynamisch mit dem jsonencode()-Funktion-
# Aufruf. Vorteil: der Bucket-Name muss nicht doppelt gepflegt werden.
resource "aws_s3_bucket_policy" "website" {
  bucket = aws_s3_bucket.website.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.website.arn}/*"
      }
    ]
  })

  # Wichtig: die Policy darf erst NACH dem Public Access Block angelegt
  # werden, sonst lehnt AWS sie ab ("public policies are blocked").
  depends_on = [aws_s3_bucket_public_access_block.website]
}


# 4. Website-Konfiguration
#
# Der Bucket weiss jetzt: wenn jemand "/" aufruft, liefere "index.html" aus.
resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.website.id

  index_document {
    suffix = "index.html"
  }

  # Optional: eigene Fehlerseite. Lassen wir hier leer.
  # error_document {
  #   key = "error.html"
  # }
}


# 5. index.html hochladen
#
# Die Datei liegt im Repo unter website/index.html.
# path.module zeigt auf das Verzeichnis dieser .tf-Datei.
resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.website.id
  key          = "index.html"
  source       = "${path.module}/../website/index.html"
  content_type = "text/html"

  # etag sorgt dafuer, dass Terraform merkt, wenn die HTML-Datei lokal
  # geaendert wurde — und sie dann neu hochlaedt.
  etag = filemd5("${path.module}/../website/index.html")
}
