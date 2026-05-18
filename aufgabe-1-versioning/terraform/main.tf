# main.tf
# Jede "resource"-Block beschreibt EIN Stück Infrastruktur in AWS.
# Terraform kümmert sich darum, alles in der richtigen Reihenfolge anzulegen.


# 1. Der Bucket selbst.
# Das ist die Grundlage — alles andere hängt an diesem Bucket dran.
resource "aws_s3_bucket" "lab" {
  bucket = var.bucket_name

  # Damit terraform destroy klappt, auch wenn noch Objekte drin sind.
  # ACHTUNG: in echter Produktion NIE so machen — schützt vor Datenverlust.
  force_destroy = true

  tags = {
    Project = "storage-lab"
    Aufgabe = "1-versioning"
  }
}


# 2. Versionierung aktivieren.
# Das ist seit AWS Provider 4.x eine eigene Ressource (vorher war's eine
# Eigenschaft des Buckets selbst). Macht die Konfiguration sauberer.
resource "aws_s3_bucket_versioning" "lab" {
  bucket = aws_s3_bucket.lab.id

  versioning_configuration {
    status = "Enabled"
  }
}


# 3. Lifecycle-Regel: alte Versionen nach 30 Tagen löschen.
# Verhindert, dass sich über Monate ungenutzte Datenleichen ansammeln
# und Kosten verursachen.
resource "aws_s3_bucket_lifecycle_configuration" "lab" {
  bucket = aws_s3_bucket.lab.id

  rule {
    id     = "alte-versionen-aufraeumen"
    status = "Enabled"

    # Filter mit leerem Prefix = "auf alle Objekte im Bucket anwenden"
    filter {
      prefix = ""
    }

    # "noncurrent" = alle Versionen, die NICHT die aktuelle sind.
    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }

  # Wichtig: Lifecycle braucht Versioning. Mit depends_on stellen wir sicher,
  # dass Terraform die Versionierung VOR der Lifecycle-Regel anlegt.
  depends_on = [aws_s3_bucket_versioning.lab]
}


# 4. Version 1 der Datei hochladen.
# Die Datei liegt im Repo unter dateien/v1/daten.txt — von hier aus
# einen Ordner hoch und dann rein.
resource "aws_s3_object" "daten_v1" {
  bucket = aws_s3_bucket.lab.id
  key    = "daten.txt"
  source = "${path.module}/../dateien/v1/daten.txt"

  # etag sorgt dafür, dass Terraform merkt, wenn sich die Datei lokal ändert.
  etag = filemd5("${path.module}/../dateien/v1/daten.txt")

  # Versionierung muss schon an sein, bevor wir hochladen — sonst landet
  # diese Datei als "Version null", was Verwirrung stiftet.
  depends_on = [aws_s3_bucket_versioning.lab]
}
