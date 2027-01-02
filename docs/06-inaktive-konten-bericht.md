# Bericht über inaktive Konten mit PowerShell

## Aufgabe

In vielen Unternehmen bleiben Konten ausgeschiedener Mitarbeiter aktiv. Solche Konten sind ein Sicherheitsrisiko: Niemand überwacht sie, das Kennwort ist alt, und ein Angreifer kann sie unbemerkt nutzen. Ziel war ein Skript, das aktive Konten ohne Anmeldung seit einer festgelegten Anzahl von Tagen auflistet und als CSV-Bericht speichert.

## Umsetzung

Skript: `scripts/Get-InactiveUsers.ps1`

- Parameter `-Tage` (Standard: 90) legt die Inaktivitätsgrenze fest
- `Get-ADUser` lädt alle aktivierten Konten mit `LastLogonDate` und `WhenCreated`
- Zwei Fälle werden erkannt:
  - Konto hat sich schon einmal angemeldet, aber seit mehr als der Grenze nicht mehr
  - Konto wurde nie benutzt und ist älter als die Grenze
- Ausgabe als Tabelle in der Konsole und als CSV-Datei `C:\Scripts\InaktiveKonten.csv`

Ausführung im Homelab (Grenze 1 Tag, da die Umgebung jung ist):

```powershell
C:\Scripts\Get-InactiveUsers.ps1 -Tage 1
```

## Ergebnis

Das Skript fand fünf inaktive Konten, darunter zwei nie benutzte Testkonten (Peter Probe, Sara Beispiel ohne `LastLogonDate`) und Konten, deren letzte Anmeldung mehrere Tage zurückliegt. Der CSV-Bericht wurde gespeichert.

![Inaktive Konten](../screenshots/29-inaktive-konten.png)

## Automatisierung

Damit der Bericht nicht von Hand gestartet werden muss, läuft er als geplante Aufgabe jeden Montag um 8:00 Uhr:

```powershell
$Aktion = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-ExecutionPolicy Bypass -File C:\Scripts\Get-InactiveUsers.ps1 -Tage 90"
$Trigger = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Monday -At 8:00
Register-ScheduledTask -TaskName "InaktiveKontenBericht" -Action $Aktion -Trigger $Trigger
```

Der Testlauf wurde manuell gestartet und mit `LastTaskResult: 0` erfolgreich abgeschlossen; der nächste Lauf ist für Montag, 04.01.2027, 8:00 Uhr geplant.

![Geplante Aufgabe](../screenshots/30-geplante-aufgabe.png)

## Gelernt

- `LastLogonDate` ist leer bei Konten, die sich nie angemeldet haben — diese Fälle muss man über `WhenCreated` abfangen, sonst übersieht man genau die gefährlichsten Konten
- Ein Bericht ist erst der erste Schritt: In der Praxis folgt das Deaktivieren der Konten nach Rücksprache, nicht das sofortige Löschen
- Solche Berichte gehören in eine regelmäßige Aufgabe (z. B. monatlich), damit verwaiste Konten gar nicht erst alt werden
