# Kennwort zurücksetzen mit PowerShell

## Aufgabe

Der häufigste Support-Fall: Ein Benutzer hat sein Kennwort vergessen und ist zusätzlich durch Fehlversuche gesperrt. Ziel war ein Skript, das in einem Schritt das Kennwort zurücksetzt, die Sperrung aufhebt und die Kennwortänderung bei der nächsten Anmeldung erzwingt.

## Umsetzung

Skript: `scripts/Reset-HomelabPassword.ps1`

```powershell
C:\Scripts\Reset-HomelabPassword.ps1 -Benutzer mmustermann
```

- Prüft zuerst, ob das Konto existiert, und bricht sonst mit klarer Meldung ab
- Fragt das neue Kennwort sicher ab (`Read-Host -AsSecureString`), es steht nirgends im Skript
- `Set-ADAccountPassword -Reset` setzt das neue Kennwort
- `Set-ADUser -PasswordNeverExpires $false` und `-ChangePasswordAtLogon $true` erzwingen die Änderung bei der nächsten Anmeldung
- `Unlock-ADAccount` hebt eine bestehende Kontosperrung auf

## Ergebnis

Das Kennwort von Max Mustermann wurde zurückgesetzt, ohne Fehlermeldung. Bei der nächsten Anmeldung muss er ein eigenes Kennwort vergeben.

![Kennwort-Reset](../screenshots/31-kennwort-reset.png)

## Gelernt

- Der erste Lauf scheiterte an `ChangePasswordAtLogon`: Auf dem Konto war `PasswordNeverExpires` aktiv, und beide Einstellungen schließen sich aus. Das Skript schaltet `PasswordNeverExpires` deshalb zuerst ab
- Ein temporäres Kennwort vom Support darf nie das endgültige sein — die erzwungene Änderung bei der nächsten Anmeldung ist Pflicht
- Vor dem Zurücksetzen immer die Identität des Anrufers prüfen; das Skript ersetzt diese Prüfung nicht
