# Aufgabe 2 — Click-Ops-Anleitung

Schritt-für-Schritt durch die AWS Console. Plant ca. **40 Minuten** ein.

> 💡 **Region:** Bevor ihr anfangt, oben rechts in der Console **eu-central-1 (Frankfurt)** auswählen.

---

## Schritt 1: Bucket anlegen

1. AWS Console → **S3** → **Create bucket**
2. **Bucket name:** z.B. `vorname-nachname-storagelab-website`
3. **AWS Region:** `USA (North-Virginia) us-east-1`
4. **WICHTIG — Block Public Access deaktivieren:**
   - Section **Block Public Access settings for this bucket**
   - Häkchen bei **Block all public access** **entfernen**
   - AWS zeigt jetzt eine rote Warnung mit Checkbox darunter: _"I acknowledge that the current settings might result in this bucket and the objects within becoming public."_
   - Diese Checkbox **bewusst setzen**
5. Rest auf Default
6. **Create bucket**

> ⚠ Diese Warnung gibt es nicht ohne Grund. In **dieser Aufgabe** ist Public Access genau das, was wir wollen — bei jedem anderen Bucket wäre es ein Sicherheitsproblem.

---

## Schritt 2: Bucket Policy einfügen

Jetzt erlauben wir der Welt, Objekte aus dem Bucket zu lesen.

1. Bucket öffnen → Tab **Permissions**
2. Section **Bucket policy** → **Edit**
3. Aus dem Repo die Datei [`policies/bucket-policy.json`](./policies/bucket-policy.json) öffnen und den Inhalt kopieren
4. In das Textfeld einfügen
5. **`BUCKET-NAME-HIER-EINSETZEN` durch euren echten Bucket-Namen ersetzen** (z.B. `vorname-nachname-storagelab-website`)
6. **Save changes**

Wenn ihr einen Tippfehler im Bucket-Namen habt: AWS speichert trotzdem, die Policy greift dann aber nicht. Genau darauf achten.

> 💡 Erklärung, was die Policy bedeutet, steht in [`policies/README.md`](./policies/README.md).

Nach dem Speichern erscheint neben dem Bucket-Namen in der Bucket-Übersicht jetzt ein **"Publicly accessible"** Hinweis. Das ist gewollt.

---

## Schritt 3: Static Website Hosting aktivieren

Bisher ist der Bucket "nur" public. Jetzt machen wir ihn zur Website.

1. Bucket → Tab **Properties**
2. Ganz nach unten scrollen → Section **Static website hosting** → **Edit**
3. **Static website hosting:** _Enable_
4. **Hosting type:** _Host a static website_
5. **Index document:** `index.html`
6. **Error document:** (leer lassen)
7. **Save changes**

Section neu laden → es wird jetzt eine **Bucket website endpoint URL** angezeigt. Etwa:

```
http://vorname-nachname-storagelab-website.s3-website.us-east-1.amazonaws.com
```

Diese URL ist euer Website-Zugang. Aufrufen → bekommt ihr wahrscheinlich `404 Not Found`, weil die index.html noch fehlt. Genau richtig.

---

## Schritt 4: index.html hochladen

1. Bucket → Tab **Objects** → **Upload**
2. **Add files** → aus dem Repo `website/index.html` auswählen
3. **Upload**

---

## Schritt 5: Website aufrufen

1. Zurück zu **Properties** → **Static website hosting** → die **Bucket website endpoint URL** kopieren
2. Im Browser öffnen
3. → Die Website sollte erscheinen

> ⚠ Falls ihr beim ersten Versuch noch die 404-Seite seht: **Inkognito-Modus** oder **Strg + F5** (Hard-Refresh) — der Browser hat die Fehlerseite gecached.

---

## Schritt 6: Experimente

Wenn alles läuft, ein paar Sachen ausprobieren:

### A) HTML ändern und neu hochladen

1. `index.html` lokal öffnen, Text ändern (z.B. die Überschrift)
2. Über **Upload** wieder hochladen (überschreibt)
3. Im Browser **Strg + F5** → Änderung sollte sichtbar sein

### B) Object URL vs. Website Endpoint

- **Object URL:** in der Objektliste auf `index.html` klicken → da steht eine `https://...s3.eu-central-1.amazonaws.com/...`-URL
- **Website Endpoint:** die URL aus Static Website Hosting (`...s3-website.eu-central-1.amazonaws.com`)

Beide funktionieren — aber unterschiedlich:
- Über **Object URL** lädt der Browser die Datei direkt — keine Index-Auflösung
- Über **Website Endpoint** funktioniert `/` → `index.html` automatisch, Fehlerseiten kann man konfigurieren, etc.

Das ist der Unterschied zwischen "S3 als Storage" und "S3 als Webserver".

### C) Was passiert, wenn ihr die Bucket Policy entfernt?

1. **Permissions** → Bucket Policy → **Delete**
2. Website-URL aufrufen → `403 Forbidden`

Der Bucket selbst ist immer noch "public", aber ohne Policy darf trotzdem keiner ran. **Block Public Access aus** ist nur die _Erlaubnis_, public zu sein — die _Wirkung_ kommt erst über die Policy. Wichtig zu verstehen.

Policy wieder einfügen → wieder live.

---

## Schritt 7: Aufräumen

> ⚠ Bucket wieder dichtmachen oder löschen — public S3-Buckets sind kein Dauerzustand.

1. Alle Objekte im Bucket löschen
2. Bucket-Übersicht → Bucket auswählen → **Delete** → Bucket-Name eintippen → bestätigen

---

## Fertig

Wenn ihr durch seid: kurz Bescheid sagen. Wer Lust hat: probiert noch mal den Terraform-Pfad — das ist die deutlich saubere Variante.
