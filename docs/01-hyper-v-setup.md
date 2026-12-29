# 01 – Hyper-V einrichten und DC01 erstellen

## Ziel

Eine isolierte Laborumgebung auf dem eigenen PC aufbauen, in der ein Windows Server als Domain Controller betrieben werden kann, ohne das Heimnetz zu beeinflussen.

## Umsetzung

1. **Internen virtuellen Switch erstellt** (`Homelab-LAN`): Die Laborgeräte kommunizieren nur untereinander. So kann der Domain Controller später selbst IP-Adressen per DHCP vergeben, ohne mit dem Router im Heimnetz zu kollidieren.
2. **Virtuelle Maschine DC01 erstellt**:
   - Generation 2
   - 4 GB RAM (feste Zuweisung, kein dynamischer Speicher – ein Domain Controller soll stabil laufen)
   - 2 virtuelle Prozessoren
   - 60 GB virtuelle Festplatte (dynamisch wachsend)
   - Netzwerk: `Homelab-LAN`
3. **Windows Server 2025 Standard (Desktop Experience)** aus dem offiziellen Microsoft-Evaluierungs-ISO installiert, deutsche Oberfläche.

![Windows Server wird installiert](../screenshots/02-server-installation.png)

## Gelernt

- Warum ein internes Netzwerk für ein AD-Labor besser ist als die Standardverbindung: kein fremder DHCP-Server, keine Störung des Heimnetzes.
- Fester Arbeitsspeicher für Serverrollen statt dynamischem Speicher.
- Desktop Experience vs. Server Core: Für den Einstieg und die Dokumentation ist die grafische Oberfläche sinnvoll.

## Nächste Schritte

- DC01 umbenennen und feste IP-Adresse vergeben
- AD DS, DNS und DHCP installieren und die Domäne einrichten
- CLIENT01 erstellen und in die Domäne aufnehmen
