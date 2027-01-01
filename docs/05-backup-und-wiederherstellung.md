# Backup und Wiederherstellung

## Ziel

Den Domain Controller DC01 sichern und die Wiederherstellung praktisch testen –
nicht nur eine Sicherung erstellen, sondern nachweisen, dass sie funktioniert.

## AD-Papierkorb aktivieren

```powershell
Enable-ADOptionalFeature -Identity 'Recycle Bin Feature' -Scope ForestOrConfigurationSet -Target 'homelab.local'
```

Damit lassen sich gelöschte AD-Objekte mit allen Attributen und
Gruppenmitgliedschaften wiederherstellen.

## Systemstatus-Sicherung

Zuerst wurde die Funktion Windows Server-Sicherung installiert:

```powershell
Install-WindowsFeature Windows-Server-Backup
```

Die Sicherung auf das Systemlaufwerk C: wurde abgelehnt – ein in die Sicherung
einbezogenes Volume kann nicht als Speicherort verwendet werden. Deshalb wurde
dem DC01 eine zweite virtuelle Festplatte (30 GB, Laufwerk E:, Bezeichnung
„Backup“) hinzugefügt und formatiert.

```powershell
wbadmin start systemstatebackup -backupTarget:E: -quiet
```

Ergebnis: „Die Sicherung des Systemstatus wurde abgeschlossen.“ Gesichert
werden unter anderem die AD-Datenbank, die Registry und SYSVOL mit den
Gruppenrichtlinien.

![Backup](../screenshots/27-backup.png)

## Wiederherstellungstest

Die Testbenutzerin Sara Beispiel wurde gelöscht und aus dem AD-Papierkorb
wiederhergestellt:

```powershell
Remove-ADUser sbeispiel
Get-ADObject -Filter "SamAccountName -eq 'sbeispiel'" -IncludeDeletedObjects | Restore-ADObject
Get-ADUser sbeispiel
```

Das Konto war danach wieder vorhanden, aktiviert und in der ursprünglichen OU
`FIRMA\Benutzer`.

![Wiederherstellung](../screenshots/28-wiederherstellung.png)

## Gelernt

- Eine Sicherung gehört nie auf dasselbe Laufwerk, das gesichert wird.
- Der AD-Papierkorb muss aktiviert sein, bevor ein Objekt gelöscht wird.
- Eine Sicherung ist erst dann vertrauenswürdig, wenn die Wiederherstellung
  getestet wurde.
