# Sicherheit und PowerShell-Automatisierung

## Ziel

Die Domäne `homelab.local` mit grundlegenden Sicherheitsrichtlinien härten,
die Wirkung testen und die Benutzeranlage mit PowerShell automatisieren.

## Kennwort- und Kontosperrungsrichtlinie

In der Default Domain Policy konfiguriert:

- Minimale Kennwortlänge: 10 Zeichen
- Komplexitätsvoraussetzungen: aktiviert
- Kennwortchronik: 5
- Maximales Kennwortalter: 90 Tage
- Kontosperrung: nach 5 fehlgeschlagenen Anmeldungen für 15 Minuten

![Kennwortrichtlinien](../screenshots/22-kennwortrichtlinien.png)
![Kontosperrung](../screenshots/23-kontosperrung.png)

## Negativtest: Least Privilege

Die Testbenutzerin Anna Beispiel wurde bewusst **nicht** in die Gruppe
`GG_Vertrieb` aufgenommen. Beim Zugriff auf `\\DC01\Vertrieb` erhielt sie
die Meldung „Sie haben keine Berechtigung“ – die NTFS-Berechtigungen wirken
also nur für die vorgesehene Gruppe.

![Negativtest](../screenshots/24-negativtest.png)

## Kontosperrung und Ereignisanzeige

Nach fünf fehlgeschlagenen Anmeldungen wurde das Konto von Max Mustermann
gesperrt. In der Ereignisanzeige des DC01 erschien das Ereignis **4740**
(Konto gesperrt). Anschließend wurde das Konto über „Active Directory-
Benutzer und -Computer“ wieder entsperrt.

Gelernt: Fehlgeschlagene Anmeldungen (4625) werden auf dem Client protokolliert,
die Kontosperrung (4740) auf dem Domain Controller. Deshalb sammeln SOC-Teams
Protokolle zentral von allen Systemen.

![Ereignisanzeige](../screenshots/25-ereignisanzeige.png)

## PowerShell: Benutzeranlage automatisieren

Das Skript `scripts/New-HomelabUser.ps1` erstellt einen AD-Benutzer in der
OU `FIRMA\Benutzer`, erzwingt eine Kennwortänderung bei der ersten Anmeldung
und nimmt den Benutzer in eine angegebene Sicherheitsgruppe auf.

```powershell
C:\Scripts\New-HomelabUser.ps1 -Vorname Sara -Nachname Beispiel -Gruppe GG_Vertrieb
```

Ergebnis: Benutzer `sbeispiel` erstellt, aktiviert und zur Gruppe
`GG_Vertrieb` hinzugefügt.

![PowerShell](../screenshots/26-powershell.png)

## Gelernt

- Gruppenrichtlinien wirken domänenweit über die Default Domain Policy.
- Berechtigungen müssen auch negativ getestet werden.
- Sicherheitsereignisse entstehen auf unterschiedlichen Systemen.
- Wiederkehrende Support-Aufgaben lassen sich mit PowerShell automatisieren.
