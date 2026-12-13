# Phase 3: IDS mit Suricata

**Ziel:** Angriffe erkennen, auch wenn die Firewall sie schon blockiert.

## Begriffe

| Wort | Erklärung |
|---|---|
| IDS | Intrusion Detection System: erkennt und **meldet** Angriffe |
| IPS | Wie ein IDS, **blockiert** aber auch. Das nutzen wir nicht |
| Suricata | Ein kostenloses IDS |
| Regel (Signatur) | Beschreibt, welcher Verkehr verdächtig ist |

Merksatz: **Die Firewall ist das Türschloss. Das IDS ist die Alarmanlage.**

## Unsere 5 Regeln

| Nr. | Alarm bei | Warum für SWDS wichtig? |
|---|---|---|
| 1 | Portscan | Angreifer suchen zuerst nach offenen Türen |
| 2 | Dateifreigabe aus dem Internet | Darüber kann sich Ransomware verbreiten |
| 3 | Unerlaubter Zugriff Betrieb → Produktion | Ein Büro-PC ist vielleicht infiziert |
| 4 | TeamViewer (Port 5938) | Alte Version in der Werft |
| 5 | Ping aus dem Internet | Jemand sucht erreichbare Geräte |

Die Regeln stehen in `swds.rules`. So liest man eine Regel:

```
alert tcp any any -> $HOME_NET 5938 (msg:"..."; flags:S; ... sid:1000004;)
```
„Melde (`alert`) jeden neuen Verbindungsversuch (`flags:S`) zu unserem Netz auf Port 5938.“
`threshold` sorgt dafür, dass nicht jedes einzelne Paket einen Alarm auslöst.

## Ausprobieren

```
docker compose exec angreifer-aussen nmap -Pn -n --max-retries 1 -p 1-100 10.10.0.2
docker compose exec ids alarme
```
Erwartet: ein Alarm „SWDS Portscan“ von 10.10.0.66.

Nach einer Änderung an `swds.rules`: `docker compose restart ids`

## Grenzen

- Suricata sieht nur Verkehr, der über die Firewall läuft. Zwei Geräte im selben Netz sprechen direkt miteinander.
  Das sieht Suricata nicht.
- Unsere Regeln melden Verbindungsversuche. Sie erkennen keine bestimmte Schadsoftware.
- Für eine echte Firma gibt es große fertige Regelsammlungen, zum Beispiel „Emerging Threats Open“.
- Jemand muss die Alarme auch lesen.

**Fertig, wenn:** ein Portscan einen Alarm auslöst und ihr die 5 Regeln erklären könnt.

Weiter mit [Phase 4: Pentests](../04-pentests/README.md)
