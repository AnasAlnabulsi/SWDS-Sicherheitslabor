# Anleitung für Leho

**Vorher:** Mazen hat den Schutz eingeschaltet. Die Firewall steht auf **unternehmen**.

### Schritt 1: Was hat Suricata bisher gesehen?

```
docker compose exec ids alarme
```

**Das sieht man:** Alarme mit Uhrzeit, Angreifer, Ziel und Grund, zum Beispiel:

```text
10.20.0.66 -> 10.30.0.10:445  SWDS Unerlaubter Zugriff Betrieb auf Produktion
10.10.0.66 -> 10.30.0.10:445  SWDS Dateizugriff (SMB) aus dem Internet
```

**Das passiert gerade:** Suricata hat die ganze Zeit mitgehört. Das sind die Angriffe von Marx und Mazen.
10.20.0.66 ist der Angreifer im Büro, 10.10.0.66 der im Internet.

**Das sage ich:** „Die Firewall ist das Türschloss, Suricata ist die Alarmanlage. Es blockiert nichts, aber es meldet.
Hier sind alle Angriffe von eben, auch die blockierten.“

### Schritt 2: Ein neuer Angriff, live

```
docker compose exec angreifer-aussen nmap -n -Pn --max-retries 1 -p 1-100 10.10.0.2
```

**Das sieht man:** `100 filtered tcp ports (no-response)`

**Das passiert gerade:** Der Angreifer probiert 100 Ports unserer Firewall. Das heißt Portscan.
Keiner antwortet, weil die Firewall alles von außen blockiert.

**Das sage ich:** „Ich gehe von Tür zu Tür und probiere, ob eine offen ist. Keine geht auf. Aber hat es jemand gemerkt?“

### Schritt 3: Der Alarm

```
docker compose exec ids alarme 3
```

**Das sieht man:** In der letzten Zeile steht `SWDS Portscan` mit der aktuellen Uhrzeit.
Falls nicht: 2 Sekunden warten und den Befehl wiederholen.

**Das passiert gerade:** Unsere Regel sagt: Ab 15 Verbindungsversuchen in 10 Sekunden gibt es einen Alarm.

**Das sage ich:** „Ja! Portscan erkannt. So weiß die Werft sofort, dass jemand nach einer Lücke sucht.“

### Schritt 4: Unsere Regeln (nur wenn Zeit ist)

```
docker compose exec ids cat /etc/suricata/swds.rules
```

**Das sieht man:** unsere fünf Regeln mit Erklärung

**Das sage ich:** „Wir haben fünf eigene Regeln: Portscan, Dateizugriff aus dem Internet, Büro greift auf Produktion zu,
TeamViewer und Ping aus dem Internet.“

**Übergabe an [Marx, Teil 2](marx.md#teil-2-pentest-und-ergebnis):** „Marx zeigt jetzt, wie wir alles getestet haben.“
