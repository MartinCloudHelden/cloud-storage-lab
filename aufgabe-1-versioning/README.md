# Aufgabe 1 — Versioning & Recovery

## Story

Stellt euch vor: in eurem S3-Bucket liegt eine wichtige Datei. Ein Kollege überschreibt sie versehentlich mit einer kaputten Version. Später löscht jemand sie ganz.

**Ohne Versionierung sind die Daten weg.**
**Mit Versionierung lässt sich jeder Stand zurückholen.**

In dieser Aufgabe baut ihr das nach — inklusive bewusstem "Unfall" und Rollback.

## Lernziele

- Einen S3-Bucket mit Versionierung anlegen
- Mehrere Versionsstände einer Datei nachvollziehen
- Eine überschriebene Datei wieder auf einen alten Stand bringen
- Verstehen, was ein **Delete Marker** ist
- Verstehen, warum **Redundanz ≠ Backup** ist

## Was ihr machen werdet

1. S3-Bucket anlegen, Versionierung aktivieren
2. `daten.txt` in Version 1 hochladen
3. `daten.txt` in Version 2 hochladen (überschreibt v1 — aber v1 bleibt erhalten)
4. Datei "aus Versehen" löschen → Delete Marker entsteht
5. Datei aus dem Delete Marker wiederherstellen → Stand ist jetzt v2
6. Gezielt auf Version 1 zurückrollen
7. Lifecycle-Regel anlegen: alte Versionen werden nach 30 Tagen aufgeräumt

## Wahl der Methode

| Variante | Wie ihr loslegt |
|---|---|
| Click-Ops | siehe [`click-ops-anleitung.md`](./click-ops-anleitung.md) |
| Terraform | siehe [`terraform/README.md`](./terraform/README.md) |

## Mitgelieferte Dateien

```
dateien/
├── v1/daten.txt   ← der gute Stand (Version 1)
└── v2/daten.txt   ← die "kaputte" Version (Version 2)
```

Beide heißen gleich (`daten.txt`) — der Witz ist, dass sie beim Upload denselben Key bekommen und sich gegenseitig überschreiben. Genau dafür ist Versionierung da.

## Reflexionsfragen (für den Debrief)

- Was wäre passiert, wenn Versionierung **vor** dem Upload von v2 _aus_ gewesen wäre?
- S3 speichert eure Daten redundant über mehrere AZs. Warum hat das **nicht** vor dem Überschreiben geschützt?
- Wie verhindert man, dass alte Versionen unbegrenzt Kosten verursachen?
- Wie würdet ihr verhindern, dass jemand die alten Versionen _absichtlich_ löscht (Stichwort Ransomware)?
