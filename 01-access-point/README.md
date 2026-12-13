# Phase 1: Access Point

**Ziel:** Geräte verbinden sich und bekommen automatisch eine Adresse.

## Begriffe

| Wort | Erklärung |
|---|---|
| Access Point | Verbindet Geräte per WLAN mit dem Netz |
| DHCP | Gibt jedem neuen Gerät automatisch eine IP-Adresse |
| DNS | Übersetzt Namen in IP-Adressen, wie ein Telefonbuch |
| NAT | Viele interne Geräte nutzen nach außen eine gemeinsame Adresse |
| Gateway | Der Ausgang aus dem eigenen Netz, hier unsere Firewall |

## Raspberry Pi und Docker im Vergleich

| Aufgabe | Raspberry Pi | Unser Labor |
|---|---|---|
| Funk (WLAN) | `hostapd` | **ersetzt** durch das Docker-Netz „betrieb“ |
| Adressen und Namen | `dnsmasq` | `dnsmasq`, gleiches Programm |
| Internet teilen | `iptables` mit NAT | `iptables` mit NAT, gleiche Befehle |
| Firewall | `iptables` | `iptables`, gleiche Befehle |

**Ehrlich gesagt fehlt:** echter Funk und damit die WLAN-Verschlüsselung (WPA2/WPA3). Das können wir hier nicht testen.
Für einen echten Pi liegt eine Vorlage in `raspberry-pi/hostapd.conf`. Sie ist nicht auf einem Pi getestet.
Auf dem Pi müsste man außerdem die Adressen und Netzwerknamen anpassen.

## Ausprobieren

1. Hat der Arbeitsplatz seine Adresse per DHCP bekommen?

   ```
   docker compose logs client-konstruktion
   ```
   Erwartet: `Adresse per DHCP erhalten: 10.20.0.50`

2. Funktioniert DNS?

   ```
   docker compose exec client-konstruktion dig +short produktion.swds.lan
   ```
   Erwartet: `10.30.0.10`

3. Welche Adressen sind vergeben? Datei `data/firewall/dhcp-leases.txt` öffnen.

## Dateien

- `dnsmasq.conf`: Einstellungen für DHCP und DNS
- `start.sh`: startet alles und setzt den letzten Firewall-Modus

**Fertig, wenn:** der Arbeitsplatz die Adresse 10.20.0.50 hat und Namen auflösen kann.

Weiter mit [Phase 2: Firewall](../02-firewall/README.md)
