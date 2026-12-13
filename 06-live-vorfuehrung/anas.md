# Anleitung für Anas

## Teil 1: Bei null anfangen

**Vorher:** Das Terminal ist im Projektordner offen.

### Schritt 1: Alles beenden

```
docker compose down
```

**Das sieht man:** Container und Netze werden entfernt („Removed“).

**Das passiert gerade:** Alle 8 Container und die 3 Netze verschwinden. Die Bauvorlagen (Images) bleiben auf dem Laptop.

**Das sage ich:** „Wir fangen bei null an, damit ihr alles von Anfang an seht.“

### Schritt 2: Alle alten Daten löschen

Windows (PowerShell):

```powershell
Remove-Item -Recurse -Force data
```

Mac und Linux:

```bash
rm -rf data
```

**Das sieht man:** nichts. Keine Meldung heißt: Es hat geklappt.

**Das passiert gerade:** Alte Alarme, Testergebnisse und Einstellungen sind weg. Der Ordner `data` entsteht gleich neu.

**Achtung:** Nur `data` löschen, nichts anderes. Eigene Ergebnisse vorher kopieren, wenn ihr sie behalten wollt.

### Schritt 3: Labor starten

```
docker compose up -d
```

**Das sieht man:** 8 Container starten, nach etwa 10 Sekunden ist alles fertig.

**Das passiert gerade:** Docker baut die Werft auf: drei Netze, eine Firewall, zwei Server, einen Arbeitsplatz,
eine Webseite, zwei Angreifer und Suricata.

**Das sage ich:** „Normalerweise braucht man dafür einen Raspberry Pi und mehrere Computer. Bei uns läuft alles in Docker.“

### Schritt 4: Zeigen, was läuft

```
docker compose ps --format "table {{.Service}}\t{{.Status}}"
```

**Das sieht man:** 8 Zeilen, überall steht „Up“.

**Das sage ich:** „`firewall` ist unser Raspberry Pi. `angreifer-aussen` sitzt im Internet. `angreifer-innen` sitzt schon
im Büro, zum Beispiel nach einer Phishing-Mail. Auf `server-produktion` liegt der geheime Konstruktionsplan.“

### Schritt 5: Schutz ausschalten

```
docker compose exec firewall modus offen
```

**Das sieht man:** `Firewall-Modus ist jetzt: offen`

**Das passiert gerade:** Nach dem Start schützt die Firewall von selbst. Wir schalten das jetzt aus, alles ist erlaubt.

**Das sage ich:** „Zuerst zeigen wir, was ohne Schutz passiert. Marx spielt jetzt den Angreifer.“

**Übergabe an [Marx](marx.md).** Die Firewall steht auf **offen**.

---

## Teil 2: Fazit

**Vorher:** Marx hat die Tabelle mit den 6 Pentests gezeigt.

Kein Befehl nötig. Folie 11 im PDF zeigen.

**Das sage ich:**

> Ohne Schutz konnten beide Angreifer den geheimen Plan lesen. Mit unseren Regeln kam keiner mehr in die Produktion, und
> die Konstruktion konnte trotzdem arbeiten. Suricata hat die Angriffe gemeldet.
>
> Perfekt ist das nicht: Der Server im Büro ist für einen Angreifer im selben Netz weiter erreichbar. Und gegen
> Ransomware braucht man auch Backups, Updates und Schulungen. Danke! Habt ihr Fragen?

Antworten auf mögliche Fragen: [Vorbereitung](../05-dokumentation/PRAESENTATION.md#mögliche-fragen)

**Nach der Vorführung** das Labor beenden: `docker compose down`
