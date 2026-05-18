# Storage Lab — S3 mit AWS

Übungsaufgaben zu **Modul 8 (Storage in der Cloud)**.

## Aufgaben

| # | Thema | Was ihr baut |
|---|---|---|
| 1 | **Versioning & Recovery** | Bucket mit Versionierung, Datei überschreiben und wiederherstellen |
| 2 | **Static Website Hosting** | Statische Website öffentlich über S3 bereitstellen |

Beide Aufgaben sind eigenständig — Reihenfolge frei wählbar. Empfehlung: erst Aufgabe 1 (einfacher), dann Aufgabe 2.

## Zwei Wege, ein Ziel

Jede Aufgabe gibt es in **zwei Varianten**:

- **Click-Ops** — alles in der AWS Console klicken. Empfohlen, wenn ihr S3 noch nicht oft benutzt habt.
- **Terraform** — die gleiche Infrastruktur als Code beschreiben. Für alle, die schon weiter sind oder sich die Challenge holen wollen.

Sucht euch aus, was zu eurem Tempo passt. Wer Aufgabe 1 in Click-Ops macht, darf für Aufgabe 2 zu Terraform wechseln (und umgekehrt).

## Voraussetzungen

- Zugriff auf AWS Console in der Sandbox
- Browser
- Für Terraform-Pfad: lokal installiertes Terraform + konfigurierte AWS-Credentials (werden beim Sanbox-Start angezeigt)

## Wichtige Regeln

- **Bucket-Namen müssen eindeutig sein.** Nehmt ein Muster wie `vorname-nachname-storagelab-aufgabe1`.
- **Region:** wenn nichts anderes vereinbart, nehmt `us-east-1` (USA North Virginia).

## Hilfe

Wenn ihr feststeckt: kurz Bescheid sagen, nicht stundenlang Google quälen.
