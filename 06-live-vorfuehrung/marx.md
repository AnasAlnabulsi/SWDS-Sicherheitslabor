# Anleitung für Marx

## Teil 1: Das Netz und der Angriff

**Vorher:** Die Firewall steht auf **offen**. Prüfen mit `docker compose exec firewall modus`.

### Schritt 1: Ein PC meldet sich im Netz an

```
docker compose logs client-konstruktion
```

**Das sieht man:** In der letzten Zeile steht `Adresse per DHCP erhalten: 10.20.0.50`

**Das passiert gerade:** Der PC hat gefragt: „Wer gibt mir eine Adresse?“ Unser Access Point hat geantwortet. Das heißt DHCP.

**Das sage ich:** „So wie euer Handy im WLAN automatisch eine Adresse bekommt. Nur der Funk ist bei uns nachgebildet.“

### Schritt 2: Normale Arbeit im Büro

```
docker compose exec client-konstruktion curl http://www.lieferant.example
```

**Das sieht man:** `Webseite im Internet`

**Das passiert gerade:** Der Access Point übersetzt den Namen in eine Adresse (DNS) und leitet den PC ins Internet (NAT).

**Das sage ich:** „Das Netz funktioniert. Jetzt werde ich zum Angreifer.“

### Schritt 3: Der Angreifer sucht offene Türen

```
docker compose exec angreifer-innen nmap -n -Pn -p 22,80,445,5938,8080 10.30.0.10
```

**Das sieht man:** Port 445, 5938 und 8080 sind `open`.

**Das passiert gerade:** `nmap` klopft an fünf Ports des Produktionsservers. Drei antworten.
445 ist die Dateifreigabe, 5938 TeamViewer und 8080 der CNC-Status.

**Das sage ich:** „Ich sitze im Büro und sehe trotzdem den Server der Produktion. Port 445 ist interessant, da liegen Dateien.“

### Schritt 4: Der Angreifer im Büro klaut den Plan

```
docker compose exec angreifer-innen smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"
```

**Das sieht man:** den Text mit `VERTRAULICH`

**Das passiert gerade:** Der Angreifer öffnet die Dateifreigabe ohne Passwort und liest den Plan.

**Das sage ich:** „Das war es schon. Der geheime Konstruktionsplan ist weg.“

### Schritt 5: Auch aus dem Internet geht es

```
docker compose exec angreifer-aussen smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"
```

**Das sieht man:** den gleichen Text

**Das sage ich:** „Ohne Regeln schafft es sogar jemand aus dem Internet. Mazen, bitte schütze uns!“

**Übergabe an [Mazen](mazen.md).** Die Firewall steht noch auf **offen**.

---

## Teil 2: Pentest und Ergebnis

**Vorher:** Die Firewall steht auf **unternehmen**. Leho ist fertig.

### Schritt 6: Einen ganzen Pentest starten

```
docker compose exec angreifer-innen pentest
```

**Das sieht man:** fünf Tests nacheinander, am Ende `NEIN: kein Zugriff`. Das dauert etwa 20 Sekunden.

**Das passiert gerade:** Unser Skript macht alle Tests automatisch: `ping`, `traceroute`, `dig`, `nmap` und den Versuch,
den Plan zu kopieren. `filtered` heißt: keine Antwort, die Firewall blockiert.

**Das sage ich, während es läuft:** „Ein Pentest ist ein erlaubter Angriff auf das eigene System. Wir haben drei Skripte
von außen und von innen getestet, also sechs Pentests. Hier läuft einer davon.“

### Schritt 7: Alle 6 Ergebnisse

Kein Befehl. **Folie 9** im [PDF](../05-dokumentation/Praesentation_Projektaufgabe1.pdf) zeigen.

**Das sage ich:** „Diese sechs Tests haben wir vorher gemacht. ‚Offen‘ ist gefährlich. ‚Geschlossen‘ ist sicher, aber
niemand kann arbeiten. Nur ‚Unternehmen‘ schafft beides. Anas fasst jetzt zusammen.“

**Übergabe an [Anas, Teil 2](anas.md#teil-2-fazit).**
