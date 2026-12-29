# 03 – Benutzer-Onboarding: AD-Benutzer, Gruppe, Freigabe und GPO

## Ziel

Ein neuer Mitarbeiter (Testbenutzer Max Mustermann, Abteilung Vertrieb) soll sich an einem Domänen-Client anmelden und automatisch Zugriff auf den Abteilungsordner als Netzlaufwerk `V:` erhalten – ohne dass Rechte direkt an den Benutzer vergeben werden.

## Umsetzung

### 1. OU-Struktur und Benutzer

- OU-Struktur auf dem DC01 angelegt: `FIRMA` mit den Unter-OUs `Benutzer` und `Computer`
- Testbenutzer **Max Mustermann** (`mmustermann`) in der OU `FIRMA → Benutzer` erstellt
- Computerobjekt **CLIENT01** aus dem Standardcontainer `Computers` in die OU `FIRMA → Computer` verschoben

![Benutzer in der OU](../screenshots/16-benutzer-max.png)

### 2. Sicherheitsgruppe

- Globale Sicherheitsgruppe **`GG_Vertrieb`** erstellt
- Max Mustermann als Mitglied hinzugefügt

Rechte werden grundsätzlich über Gruppen vergeben, nicht direkt an einzelne Benutzer (AGDLP-Prinzip). So lässt sich der Zugriff bei Abteilungswechseln allein über die Gruppenmitgliedschaft steuern.

![Gruppe GG_Vertrieb](../screenshots/18-gruppe-vertrieb.png)

### 3. Freigabe und NTFS-Berechtigungen

- Ordner `C:\Daten\Vertrieb` auf dem DC01 erstellt und als `\\DC01\Vertrieb` freigegeben
- Freigabeberechtigung: `Jeder` – Vollzugriff (die eigentliche Einschränkung erfolgt über NTFS)
- NTFS-Berechtigung: `GG_Vertrieb` – **Ändern**
- Geerbte Berechtigung der Gruppe `Benutzer` entfernt (Vererbung deaktiviert und in explizite Berechtigungen konvertiert), damit nur die Abteilungsgruppe Zugriff hat

![NTFS-Berechtigungen](../screenshots/19-ntfs-vertrieb.png)

### 4. Laufwerkszuordnung per Gruppenrichtlinie

- Gruppenrichtlinienobjekt **`GPO_Laufwerk_Vertrieb`** erstellt und mit der OU `FIRMA → Benutzer` verknüpft
- Unter *Benutzerkonfiguration → Einstellungen → Windows-Einstellungen → Laufwerkszuordnungen* ein zugeordnetes Laufwerk angelegt:
  - Aktion: Erstellen
  - Speicherort: `\\DC01\Vertrieb`
  - Laufwerksbuchstabe: `V:`
  - Beschriftung: Vertrieb

![GPO Laufwerkszuordnung](../screenshots/20-gpo-laufwerk.png)

## Ergebnis / Test

Anmeldung als `HOMELAB\mmustermann` auf CLIENT01: Das Laufwerk **Vertrieb (V:)** wurde automatisch verbunden. Eine Testdatei konnte im Ordner erstellt werden – die Ändern-Berechtigung der Gruppe wirkt wie vorgesehen.

![Test auf CLIENT01](../screenshots/21-laufwerk-test.png)

## Gelernt

- **Deny schlägt Allow:** Eine versehentlich gesetzte „Verweigern"-Berechtigung für die Gruppe `Benutzer` hätte auch Max den Zugriff verweigert, da er Mitglied dieser Gruppe ist. Der Eintrag musste entfernt werden, statt Rechte zu übersteuern.
- Geerbte NTFS-Berechtigungen lassen sich nicht direkt löschen – zuerst Vererbung deaktivieren und in explizite Berechtigungen konvertieren.
- Freigabe- und NTFS-Berechtigungen wirken gemeinsam; die restriktivere Berechtigung entscheidet. Üblich ist: Freigabe offen lassen, Zugriff über NTFS steuern.
- Gruppenrichtlinien für Benutzer wirken auf die OU, in der das Benutzerobjekt liegt – nicht auf die OU des Computers.

## Nächste Schritte

- Kennwortrichtlinie per GPO
- Zugriffstest mit einem Benutzer außerhalb der Gruppe (Negativtest)
- Benutzeranlage per PowerShell automatisieren
