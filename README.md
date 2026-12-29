# Windows Server Homelab

Praxisnahes Homelab zur Vorbereitung auf eine Tätigkeit im IT-Support und in der Systemadministration. Die Umgebung wird Schritt für Schritt aufgebaut, dokumentiert und getestet – von der Virtualisierung mit Hyper-V über Active Directory und Gruppenrichtlinien bis zum vollständigen Benutzer-Onboarding.

## Umgebung

| System | Betriebssystem | Aufgabe |
|---|---|---|
| DC01 | Windows Server 2025 Standard (Desktop Experience) | Domain Controller: AD DS, DNS, DHCP, Gruppenrichtlinien |
| CLIENT01 | Windows 11 Pro | Domänenclient für Tests |

- Virtualisierung: Hyper-V (Windows 11 Pro als Host)
- Eigenes internes virtuelles Netzwerk (`Homelab-LAN`), getrennt vom Heimnetz
- Domäne: `homelab.local`, DC01 mit statischer IP `192.168.10.10`, DHCP-Bereich `192.168.10.100–200`
- Alle Systeme mit deutscher Oberfläche, wie in einer österreichischen Arbeitsumgebung

## Dokumentierte Aufgaben

1. [Hyper-V einrichten und DC01 erstellen](docs/01-hyper-v-setup.md) – ✅ abgeschlossen
2. [Domain Controller: AD DS, DNS und DHCP](docs/02-domain-controller.md) – ✅ abgeschlossen
3. [Benutzer-Onboarding: AD-Benutzer, Gruppe, Freigabe und GPO](docs/03-user-onboarding.md) – ✅ abgeschlossen und auf dem Client getestet

Jede Aufgabe ist mit Ziel, Umsetzung, Screenshots und den wichtigsten Lernpunkten dokumentiert.

## Eingesetzte Fähigkeiten

Active Directory (AD DS) · Gruppenrichtlinien (GPO) · DNS · DHCP · NTFS-Berechtigungen · Freigaben · Hyper-V · Windows Server 2025 · Windows 11

## Nächste Schritte

- Kennwortrichtlinie per GPO
- Zugriffstest mit einem Benutzer außerhalb der Gruppe (Negativtest)
- Benutzeranlage per PowerShell automatisieren
- Backup und Restore testen

## Über mich

NetzwerkTechniker (WIFI Wien, 2026) und gelernter Koch mit mehreren Jahren Berufserfahrung in der Gastronomie. Dieses Homelab dient dazu, das Gelernte praktisch anzuwenden und nachvollziehbar zu dokumentieren – als Vorbereitung auf eine Einstiegsposition im IT-Support / Helpdesk in Wien und Umgebung.
