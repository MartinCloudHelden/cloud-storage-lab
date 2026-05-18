# Aufgabe 1 — Click-Ops-Anleitung

Schritt-für-Schritt durch die AWS Console. Plant ca. **30–40 Minuten** ein.

> 💡 **Region:** Bevor ihr anfangt, oben rechts in der Console **us-east-1 (USA North Virginia)** auswählen, falls nicht anders abgesprochen.

---

## Schritt 1: Bucket anlegen

1. AWS Console öffnen → Service **S3** suchen
2. **Create bucket** klicken
3. **Bucket name:** etwas Eindeutiges, z.B. `vorname-nachname-storagelab-versioning`
4. **AWS Region:** `USA (North-Virginia) us-east-1` (nur da haben wir die Berechtigung)
5. Rest **auf Default lassen** (Block Public Access bleibt an — der Bucket soll privat sein)
6. Unten **Create bucket** klicken

---

## Schritt 2: Versionierung aktivieren

1. In den neu erstellten Bucket reinklicken
2. Tab **Properties** öffnen
3. Section **Bucket Versioning** suchen → **Edit**
4. **Enable** auswählen
5. **Save changes**

> ⚠ Versioning lässt sich nach Aktivierung nur noch _suspenden_, nicht mehr ganz abschalten. Das ist by design.

---

## Schritt 3: Version 1 hochladen

1. Tab **Objects** öffnen
2. **Upload** klicken
3. **Add files** → wählt aus dem Repo die Datei `dateien/v1/daten.txt`
4. **Upload**
5. Datei `daten.txt` taucht jetzt im Bucket auf
6. **Kurz prüfen:** Datei anklicken → **Open** oder **Download** → Inhalt sollte "Version 1 — Originalstand" zeigen

---

## Schritt 4: Version 2 hochladen (das "kaputte" Update)

1. Im Bucket-Root (also nicht in der Datei drin) → **Upload** klicken
2. **Add files** → wählt jetzt `dateien/v2/daten.txt`
3. **Upload**

> ⚠ Die zweite Datei heißt **gleich** wie die erste (`daten.txt`). In S3 ist das ein Überschreiben — aber wegen Versioning bleibt v1 erhalten, sie wird nur nicht mehr als "aktuelle Version" angezeigt.

4. **Prüfen:** in der Objects-Liste oben den Toggle **Show versions** einschalten. Ihr seht jetzt **zwei Einträge** mit demselben Key `daten.txt`, aber unterschiedlichen **Version IDs**.
5. **Download** der aktuellen Version → sollte "Version 2 — KAPUTT" zeigen.

---

## Schritt 5: Datei "aus Versehen" löschen

1. **Show versions** wieder ausschalten (dann seht ihr nur die aktuelle Version)
2. Häkchen bei `daten.txt` setzen → **Delete**
3. AWS fragt: zur Bestätigung `delete` eintippen → **Delete objects**
4. Datei verschwindet aus der Liste

**Was ist jetzt passiert?**

Die Datei wurde **nicht wirklich gelöscht**. S3 hat einen **Delete Marker** als neueste Version gesetzt. Die alten Versionen v1 und v2 existieren weiter.

5. **Show versions** wieder _einschalten_ → ihr seht jetzt **drei Einträge**:
   - Delete Marker (neueste, sorgt dafür dass die Datei "weg" aussieht)
   - Version 2 (`Version 2 — KAPUTT`)
   - Version 1 (`Version 1 — Originalstand`)

---

## Schritt 6: Erstmal die Löschung rückgängig machen

1. Häkchen beim **Delete Marker** setzen (nur diesen einen Eintrag)
2. **Delete** → bestätigen mit `permanently delete`
3. Delete Marker ist weg → die Datei ist zurück
4. **Show versions** aus → Datei ist wieder da
5. Download → das ist immer noch **Version 2** (die kaputte). Das wollten wir so noch nicht.

---

## Schritt 7: Auf Version 1 zurückrollen

Jetzt der eigentliche Rollback. AWS hat keinen Button "stell v1 wieder her" — wir müssen es selbst machen. Zwei Wege:

### Variante A: v2 endgültig löschen

1. **Show versions** ein
2. Häkchen bei dem Eintrag mit dem Inhalt von **Version 2** (an der Version ID oder am Datum erkennbar)
3. **Delete** → mit `permanently delete` bestätigen
4. **Show versions** aus → die Datei zeigt jetzt v1 als aktuelle Version
5. Download → Inhalt "Version 1 — Originalstand" ✅

### Variante B: v1 nochmal hochladen

1. Auf den v1-Eintrag klicken → **Download**
2. Die heruntergeladene Datei wieder als `daten.txt` **hochladen**
3. v1 ist dadurch zur _neuesten_ Version geworden (eine Kopie davon)
4. Die ursprünglichen v1 und v2 existieren weiter im Versionsverlauf

> **Welche Variante ist besser?** Kommt drauf an. Variante A wirft die "kaputte" Version weg — sauberer Stand. Variante B behält den vollständigen Verlauf — besser für Audit/Forensik.

---

## Schritt 8: Lifecycle-Regel anlegen

Alte Versionen kosten Geld. Räumen wir auf.

1. Bucket → Tab **Management**
2. **Create lifecycle rule**
3. **Rule name:** `alte-versionen-aufraeumen`
4. **Rule scope:** _Apply to all objects in the bucket_ → Häkchen bestätigen
5. **Lifecycle rule actions:** _Permanently delete noncurrent versions of objects_
6. **Days after objects become noncurrent:** `30`
7. **Create rule**

Damit werden alte Versionen automatisch nach 30 Tagen gelöscht. Aktuelle Versionen bleiben für immer.

---

## Schritt 9: Aufräumen

> ⚠ **Wichtig — sonst laufen Kosten an.**

1. Bucket öffnen → **Objects** → **Show versions** ein
2. Alle Objekte _inklusive aller Versionen und Delete Marker_ auswählen → **Delete** → mit `permanently delete` bestätigen
3. Zurück zur Bucket-Übersicht → Bucket auswählen → **Delete** → Bucket-Name eintippen → bestätigen

---

## Fertig

Wenn ihr durch seid: kurz im Chat melden oder Bescheid sagen. Wer schneller war: schaut euch Aufgabe 2 an oder probiert den Terraform-Pfad.
