# 02 – Domain Controller: AD DS, DNS und DHCP

## Ziel

DC01 zum Domain Controller der neuen Domäne `homelab.local` machen, inklusive DNS für die Namensauflösung und DHCP für die automatische IP-Vergabe an Clients.

## Umsetzung

1. **Statische IP-Adresse vergeben**: `192.168.10.10/24`, als DNS-Server sich selbst eingetragen. Ein Domain Controller darf keine dynamische Adresse haben.

   ![Statische IP-Adresse](../screenshots/04-statische-ip.png)

2. **Serverrollen installiert**: Active Directory-Domänendienste, DNS-Server und DHCP-Server über den Server-Manager.

   ![Serverrollen auswählen](../screenshots/05-serverrollen.png)

3. **Server zum Domain Controller heraufgestuft**: Neue Gesamtstruktur mit der Stammdomäne `homelab.local`, DNS-Server und Globaler Katalog aktiviert, DSRM-Kennwort gesetzt.

   ![Bereitstellungskonfiguration](../screenshots/06-domaenenkonfiguration.png)

4. **Voraussetzungsprüfung bestanden**: Alle erforderlichen Komponenten erfolgreich geprüft. Die Warnung zur fehlenden DNS-Delegierung ist in einem abgeschlossenen Labor ohne übergeordnete Zone normal und erfordert keine Aktion.

   ![Voraussetzungsprüfung](../screenshots/07-voraussetzungspruefung.png)

5. **Ergebnis**: Nach dem Neustart läuft DC01 als Domain Controller mit den Rollen AD DS, DHCP und DNS.

   ![Rollenübersicht im Server-Manager](../screenshots/08-rollen-uebersicht.png)

## Gelernt

- Reihenfolge ist wichtig: erst umbenennen und statische IP vergeben, dann Rollen installieren, dann heraufstufen.
- Der DNS-Server zeigt auf sich selbst, damit die Domäne ihre eigenen Einträge findet.
- Warnungen in der Voraussetzungsprüfung lesen und einordnen, statt sie zu ignorieren.

## Nächste Schritte

- DHCP-Konfiguration abschließen (Autorisierung) und IP-Bereich (Scope) erstellen
- CLIENT01 erstellen, Windows 11 Pro installieren und in die Domäne aufnehmen
