# Aufgabe 2 — Static Website Hosting

## Story

S3 ist nicht nur ein Datenlager — ein Bucket kann auch direkt eine Website ausliefern. Kein Webserver, kein Linux, kein Apache. Einfach: HTML hochladen, Bucket public, fertig.

In dieser Aufgabe deployt ihr eine einfache statische Website über S3.

## Lernziele

- Block Public Access **bewusst** deaktivieren — und verstehen, warum AWS das so umständlich macht
- Eine **Bucket Policy** schreiben (erste Berührung mit IAM-JSON)
- **Static Website Hosting** konfigurieren
- Den Unterschied verstehen zwischen:
  - "Datei ist im Bucket" → Object URL → erfordert Auth
  - "Website ist gehostet" → Website Endpoint → öffentlich ausgeliefert

## Was ihr machen werdet

1. S3-Bucket anlegen
2. Block Public Access deaktivieren (mit allen Warnhinweisen)
3. Bucket Policy einfügen, die öffentliches Lesen erlaubt
4. Static Website Hosting aktivieren, `index.html` als Default-Dokument
5. `index.html` hochladen
6. Im Browser aufrufen — Website ist live

## Wahl der Methode

| Variante | Wie ihr loslegt |
|---|---|
| Click-Ops | siehe [`click-ops-anleitung.md`](./click-ops-anleitung.md) |
| Terraform | siehe [`terraform/README.md`](./terraform/README.md) |

## Mitgelieferte Dateien

```
website/
└── index.html              ← die Website (selbsterklärend, könnt ihr anpassen)

policies/
└── bucket-policy.json      ← Bucket Policy mit Platzhalter <BUCKET-NAME>
```

## Reflexionsfragen (für den Debrief)

- Warum macht AWS es so umständlich, einen Bucket public zu machen?
- Was ist der Unterschied zwischen "Bucket public" und "Object public"?
- Warum reicht es **nicht**, nur "Block Public Access" auszuschalten — warum braucht es zusätzlich die Bucket Policy?
- Wann ist ein public Bucket eine **gute** Idee, wann eine **katastrophale**?
- Was passiert mit der Bucket Policy, wenn ihr in der Policy einen falschen Bucket-Namen einsetzt?

## ⚠ Wichtige Hinweise

- **Diese Aufgabe ist die seltene Ausnahme**, in der ein Bucket bewusst public ist. In **99% der Fälle** ist Public Access ein Sicherheitsleck. Macht hinterher den Bucket wieder dicht oder löscht ihn.
- **Keine sensiblen Daten** in den Bucket laden, solange er public ist.
