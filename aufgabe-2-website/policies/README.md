# Bucket Policy — was steht da eigentlich drin?

Die `bucket-policy.json` ist euer erstes Stück **IAM-JSON**. Hier eine kurze Erklärung, was die einzelnen Felder bedeuten.

```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "PublicReadGetObject",
            "Effect": "Allow",
            "Principal": "*",
            "Action": "s3:GetObject",
            "Resource": "arn:aws:s3:::BUCKET-NAME-HIER-EINSETZEN/*"
        }
    ]
}
```

| Feld | Bedeutung |
|---|---|
| `Version` | Sprachversion der Policy (immer `2012-10-17`, ist ein AWS-interner Standard, nicht das heutige Datum) |
| `Statement` | Liste von Regeln. Eine Policy kann mehrere haben — hier ist nur eine drin. |
| `Sid` | Statement ID — frei wählbarer Name zur Identifikation, hilft beim Debuggen |
| `Effect` | `Allow` oder `Deny` — was die Regel macht |
| `Principal` | **WER** darf? `*` heißt "jeder im Internet". Ein einzelner User wäre z.B. ein ARN. |
| `Action` | **WAS** darf gemacht werden? `s3:GetObject` = Objekte herunterladen/lesen. Nicht: schreiben, löschen, listen. |
| `Resource` | **WORAUF**? Der ARN eures Buckets, mit `/*` für "alle Objekte drin". Nicht der Bucket selbst, nur sein Inhalt. |

## Das Muster "Wer darf was worauf?"

Das ist der Kern jeder IAM-Policy. Wenn ihr euch das merkt, könnt ihr 80% aller AWS-Policies lesen.

- **Wer** → `Principal`
- **Was** → `Action`
- **Worauf** → `Resource`
- **Erlauben oder verbieten** → `Effect`

## Was muss ich ändern?

Nur eine Stelle: `BUCKET-NAME-HIER-EINSETZEN` durch euren echten Bucket-Namen ersetzen.

Beispiel: heißt euer Bucket `klaus-muster-storagelab-website`, wird daraus:

```
"Resource": "arn:aws:s3:::klaus-muster-storagelab-website/*"
```

## Warum nicht den Bucket selbst, sondern nur den Inhalt?

`arn:aws:s3:::eurer-bucket` ist der **Bucket**.
`arn:aws:s3:::eurer-bucket/*` sind **alle Objekte _im_ Bucket**.

Wir wollen, dass Besucher die HTML-Datei _herunterladen_ können — das ist eine Operation auf Objekten, nicht auf dem Bucket. Daher mit `/*`.

## Was passiert, wenn ich was Falsches einsetze?

- **Bucket-Name falsch geschrieben:** AWS akzeptiert die Policy — aber sie greift nicht, weil sie sich auf einen nicht-existierenden Bucket bezieht. Eure Website bleibt unzugänglich (`403 Forbidden`).
- **`/*` vergessen:** Policy bezieht sich nur auf den Bucket selbst, nicht auf Objekte. → ebenfalls `403`.
- **`*` als Principal vergessen:** keiner darf, auch ihr nicht (außer als Bucket-Owner). → `403`.

> 💡 Wenn `403` kommt: meistens stimmt etwas an der Policy nicht. Erster Check: Bucket-Name, `/*`, Tippfehler.
