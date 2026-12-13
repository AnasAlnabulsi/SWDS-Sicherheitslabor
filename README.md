# SWDS-Sicherheitslabor

Projektaufgabe 1 im Modul Informationssicherheit (HTW Berlin, WiSe 2026/27).

Wir schützen das Netz der erfundenen Werft **SWDS** mit einer Firewall und einer Angriffserkennung.
Danach greifen wir das Netz selbst an und prüfen, ob der Schutz wirkt.

**Alles läuft in Docker auf dem eigenen Laptop. Ein Raspberry Pi ist nicht nötig.**

> **Wichtig:** Die Angriffe sind nur für dieses Labor. Fremde Netze ohne Erlaubnis zu scannen, kann strafbar sein.

## So ist das Labor aufgebaut

```mermaid
flowchart LR
    A["Angreifer außen<br>10.10.0.66"] --- F
    W["Webseite im Internet<br>10.10.0.80"] --- F
    F["Firewall und Access Point<br>überwacht von Suricata"]
    F --- B1["Server Betrieb<br>10.20.0.10"]
    F --- B2["PC Konstruktion<br>10.20.0.50"]
    F --- B3["Angreifer innen<br>10.20.0.66"]
    F --- P["Server Produktion<br>10.30.0.10"]
```

| Netz | Adressen | Bedeutung |
|---|---|---|
| Internet | 10.10.0.x | alles außerhalb der Werft |
| Betrieb | 10.20.0.x | Büro, steht für das WLAN |
| Produktion | 10.30.0.x | Maschinen und Konstruktionspläne |

## In 5 Minuten starten

1. [Docker Desktop](https://www.docker.com/products/docker-desktop/) installieren und starten.
2. Projekt herunterladen: auf GitHub **Code → Download ZIP** und entpacken (oder `git clone`).
3. Im Projektordner ein Terminal öffnen. Windows: Rechtsklick in den Ordner → „In Terminal öffnen“.
4. Labor starten. Beim ersten Mal dauert es einige Minuten:

   ```
   docker compose up -d --build
   ```

5. Prüfen, ob alles läuft. Bei allen 8 Containern muss „Up“ stehen:

   ```
   docker compose ps
   ```

6. Alle 6 Pentests starten (etwa 2 Minuten):

   Windows:
   ```
   powershell -ExecutionPolicy Bypass -File 04-pentests\pentest-alle.ps1
   ```
   Mac und Linux:
   ```
   bash 04-pentests/pentest-alle.sh
   ```

7. Ergebnis öffnen: `data/pentests/ERGEBNIS.md`

Labor beenden: `docker compose down`. Eure Daten bleiben erhalten.

## Die Phasen

Bitte der Reihe nach lesen. Jeder Ordner hat eine eigene Anleitung.

| Phase | Inhalt | Verantwortlich |
|---|---|---|
| [00 Vorbereitung](00-vorbereitung/README.md) | Docker, Netze, Server | Anas |
| [01 Access Point](01-access-point/README.md) | Adressen und Namen verteilen | Marx |
| [02 Firewall](02-firewall/README.md) | 3 Skripte: offen, geschlossen, Unternehmen | Mazen |
| [03 IDS](03-ids/README.md) | Angriffe mit Suricata erkennen | Leho |
| [04 Pentests](04-pentests/README.md) | 6 Angriffe und Vergleich | Marx |
| [05 Dokumentation](05-dokumentation/DOKUMENTATION.md) | Bericht und [Präsentation](05-dokumentation/PRAESENTATION.md) | alle |
| [06 Live-Vorführung](06-live-vorfuehrung/README.md) | Anleitung für jeden, zum Vorführen am Board | alle |

## Wo liegen die Daten?

Alles liegt im Ordner `data/`. Er entsteht beim ersten Start von selbst.

| Ordner | Inhalt |
|---|---|
| `data/firewall/` | aktiver Modus, Regeln, vergebene Adressen, DNS-Protokoll |
| `data/suricata/` | alle Alarme (`eve.json`) |
| `data/pentests/` | Ergebnisse der Angriffe und Mitschnitte für Wireshark |
| `data/server-betrieb/`, `data/server-produktion/` | Testdateien der Server |

Im Container heißt der passende Ordner immer `/data`.
Auf GitHub wird `data/` nicht hochgeladen. Ein fertiges Beispiel liegt in
[05-dokumentation/ergebnis-beispiel.md](05-dokumentation/ergebnis-beispiel.md).

Alles auf Anfang setzen: `docker compose down`, dann den Ordner `data/` löschen.

## Die wichtigsten Befehle

| Ich möchte … | Befehl |
|---|---|
| den Modus sehen | `docker compose exec firewall modus` |
| den Modus wechseln | `docker compose exec firewall modus offen` (oder `geschlossen`, `unternehmen`) |
| von außen angreifen | `docker compose exec angreifer-aussen pentest` |
| von innen angreifen | `docker compose exec angreifer-innen pentest` |
| Alarme sehen | `docker compose exec ids alarme` |

## Hilfe bei Problemen

| Problem | Lösung |
|---|---|
| `docker` wird nicht gefunden | Docker Desktop starten, Terminal neu öffnen |
| „Pool overlaps“ beim Start | Ein anderes Netz nutzt 10.10, 10.20 oder 10.30. VPN trennen und neu starten |
| `bash\r` oder „not found“ in den Meldungen | Falsche Zeilenenden. Projekt neu als ZIP herunterladen |
| Ein Container läuft nicht | `docker compose logs NAME` zeigt den Grund |
| Alles hängt | `docker compose down`, dann `docker compose up -d` |

## Auf GitHub teilen

Einmalig, von einer Person. Vorher auf github.com ein leeres Repository anlegen, am besten **privat**:

```
git init -b main
git add .
git commit -m "SWDS-Sicherheitslabor: Projektaufgabe 1"
git remote add origin https://github.com/NAME/REPOSITORY.git
git push -u origin main
```

Danach unter **Settings → Collaborators** das Team einladen. Die anderen nutzen `git clone` mit derselben Adresse.
