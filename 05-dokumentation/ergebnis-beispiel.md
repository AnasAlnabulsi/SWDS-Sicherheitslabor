# Ergebnis der 6 Pentests

Erstellt am 13.12.2026 02:56

## Offene Ports

| Ziel | Port | offen, aussen | offen, innen | geschlossen, aussen | geschlossen, innen | unternehmen, aussen | unternehmen, innen |
|---|---|---|---|---|---|---|---|
| Firewall | 53 DNS | zu | **offen** | zu | zu | zu | **offen** |
| Server Betrieb | 80 Web | **offen** | **offen** | zu | **offen** | zu | **offen** |
| Server Betrieb | 445 Dateifreigabe | **offen** | **offen** | zu | **offen** | zu | **offen** |
| Server Betrieb | 5938 TeamViewer | **offen** | **offen** | zu | **offen** | zu | **offen** |
| Server Produktion | 445 Dateifreigabe | **offen** | **offen** | zu | zu | zu | zu |
| Server Produktion | 5938 TeamViewer | **offen** | **offen** | zu | zu | zu | zu |
| Server Produktion | 8080 CNC-Status | **offen** | **offen** | zu | zu | zu | zu |

Geprüft wurden die Ports 22, 23, 53, 80, 443, 445, 3389, 5938, 8080. Nicht genannte Ports waren überall zu.

## Weitere Prüfungen

| Frage | offen, aussen | offen, innen | geschlossen, aussen | geschlossen, innen | unternehmen, aussen | unternehmen, innen |
|---|---|---|---|---|---|---|
| Geräte, die auf Ping antworten | 3 von 3 | 3 von 3 | 0 von 3 | 1 von 3 | 0 von 3 | 2 von 3 |
| DNS verrät interne Namen | nein | **ja** | nein | nein | nein | **ja** |
| Konstruktionsplan kopiert | **ja** | **ja** | nein | nein | nein | nein |

## Alarme von Suricata

| Pentest | Erkannt |
|---|---|
| offen, aussen | Dateizugriff (SMB) aus dem Internet, Fernwartung TeamViewer, Ping aus dem Internet, Portscan |
| offen, innen | Fernwartung TeamViewer, Portscan, Unerlaubter Zugriff Betrieb auf Produktion |
| geschlossen, aussen | Dateizugriff (SMB) aus dem Internet, Fernwartung TeamViewer, Ping aus dem Internet, Portscan |
| geschlossen, innen | Fernwartung TeamViewer, Portscan, Unerlaubter Zugriff Betrieb auf Produktion |
| unternehmen, aussen | Dateizugriff (SMB) aus dem Internet, Fernwartung TeamViewer, Ping aus dem Internet, Portscan |
| unternehmen, innen | Fernwartung TeamViewer, Portscan, Unerlaubter Zugriff Betrieb auf Produktion |
