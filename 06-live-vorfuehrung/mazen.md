# Anleitung für Mazen

**Vorher:** Marx hat den Plan geklaut. Die Firewall steht auf **offen**.

## Erster Versuch: alles verbieten

### Schritt 1: Alles schließen

```
docker compose exec firewall modus geschlossen
```

**Das sieht man:** `Firewall-Modus ist jetzt: geschlossen`

**Das sage ich:** „Die einfachste Idee: Wir verbieten alles.“

### Schritt 2: Der gleiche Angriff noch einmal

```
docker compose exec angreifer-innen timeout 5 smbclient -N //10.30.0.10/daten -c "ls"
```

**Das sieht man:** 5 Sekunden lang nichts, dann ist der Befehl ohne Ergebnis zu Ende.

**Das passiert gerade:** Die Firewall wirft die Pakete ohne Antwort weg (DROP). `timeout 5` beendet den Versuch.

**Das sage ich beim Warten:** „Der Angreifer wartet, aber er bekommt keine Antwort. Der Angriff ist gestoppt.“

### Schritt 3: Kann noch jemand arbeiten?

```
docker compose exec client-konstruktion curl -m 5 http://www.lieferant.example
```

**Das sieht man:** nach 5 Sekunden eine Meldung mit `curl: (28)` und `timed out`

**Das sage ich:** „Sicher, aber auch unsere Leute können nicht mehr arbeiten. Das ist keine Lösung.“

## Unsere Lösung: nur das Nötige erlauben

### Schritt 4: Unternehmens-Regeln einschalten

```
docker compose exec firewall modus unternehmen
```

**Das sieht man:** `Firewall-Modus ist jetzt: unternehmen`

**Das passiert gerade:** Zuerst wird alles verboten. Danach erlaubt das Skript einzelne Verbindungen, zum Beispiel
Webseiten, E-Mail und den Weg vom Konstruktions-PC zu den Plänen.

**Das sage ich:** „Ein Port ist wie eine Tür. Wir öffnen nur die Türen, die die Werft wirklich braucht.“

### Schritt 5: Angriff aus dem Büro

```
docker compose exec angreifer-innen timeout 5 smbclient -N //10.30.0.10/daten -c "ls"
```

**Das sieht man:** 5 Sekunden lang nichts, kein Ergebnis

**Das sage ich beim Warten:** „Das ist derselbe Angriff wie vorhin bei Marx. Jetzt klappt er nicht mehr.“

### Schritt 6: Angriff aus dem Internet

```
docker compose exec angreifer-aussen timeout 5 smbclient -N //10.30.0.10/daten -c "ls"
```

**Das sieht man:** wieder kein Ergebnis

**Das sage ich:** „Auch von außen kommt niemand mehr herein.“

### Schritt 7: Die Konstruktion kann arbeiten

```
docker compose exec client-konstruktion smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"
```

**Das sieht man:** den Text des Plans

**Das passiert gerade:** Der Konstruktions-PC hat die Adresse 10.20.0.50. Nur diese Adresse darf auf Port 445 in die Produktion.

**Das sage ich:** „Die Konstruktion braucht die Pläne und bekommt sie. Das ist der Unterschied zu ‚alles zu‘.“

### Schritt 8: Der Beweis in der Firewall

```
docker compose exec firewall iptables -L FORWARD -v -n
```

**Das sieht man:** In der ersten Zeile steht `policy DROP` mit einer Zahl, zum Beispiel `20 packets`. Darunter stehen unsere Regeln.

**Das passiert gerade:** FORWARD ist der Verkehr durch die Firewall. Die Zahl oben sind die blockierten Pakete.
Die letzte Regel mit `10.20.0.50` und `dpt:445` ist die Erlaubnis für die Konstruktion.

**Das sage ich:** „Hier sieht man, wie viele Pakete die Firewall weggeworfen hat. Aber wer sagt uns, dass uns jemand
angreift? Das zeigt jetzt Leho.“

**Übergabe an [Leho](leho.md).** Die Firewall steht auf **unternehmen**.
