# Live-Vorführung

Docker Desktop starten und ein Terminal im Projektordner öffnen. Dann die Befehle der Reihe nach kopieren.

## Neu anfangen

**1. Alles beenden**
```
docker compose down
```
Alle Container und Netze werden entfernt.

**2. Alte Daten löschen**

Windows:
```powershell
Remove-Item -Recurse -Force data
```
Mac und Linux:
```bash
rm -rf data
```
Alte Alarme und Ergebnisse sind weg. Kommt eine rote Meldung „PathNotFound“, war der Ordner schon gelöscht: einfach weitermachen.

**3. Labor starten**
```
docker compose up -d
```
Docker baut die Werft auf: Firewall, Server, Arbeitsplatz, Angreifer und Suricata.

**4. Container zeigen**
```
docker compose ps --format "table {{.Service}}\t{{.Status}}"
```
Alle 8 Container zeigen „Up“. `firewall` ersetzt den Raspberry Pi.

## Angriff ohne Schutz

**5. Schutz ausschalten**
```
docker compose exec firewall modus offen
```
Die Firewall lässt jetzt alles durch.

**6. Access Point: Ein PC bekommt seine Adresse**
```
docker compose logs client-konstruktion
```
Der PC bekommt automatisch die Adresse 10.20.0.50 (DHCP), wie ein Handy im WLAN.

**7. Offene Ports suchen**
```
docker compose exec angreifer-innen nmap -n -Pn -p 22,80,445,5938,8080 10.30.0.10
```
Der Angreifer im Büro findet drei offene Ports in der Produktion. 445 ist die Dateifreigabe.

**8. Angriff aus dem Büro**
```
docker compose exec angreifer-innen smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"
```
Der Angreifer liest den geheimen Konstruktionsplan. Man sieht „VERTRAULICH“.

**9. Angriff aus dem Internet**
```
docker compose exec angreifer-aussen smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"
```
Ohne Schutz klappt es sogar von außen.

## Schutz einbauen

**10. Alles sperren**
```
docker compose exec firewall modus geschlossen
```
Die Firewall lässt nichts mehr durch.

**11. Niemand kann arbeiten**
```
docker compose exec client-konstruktion curl -m 5 http://www.lieferant.example
```
Nach 5 Sekunden kommt „timed out“. Sicher, aber auch die Mitarbeitenden sind gesperrt.

**12. Unsere Regeln einschalten**
```
docker compose exec firewall modus unternehmen
```
Zuerst ist alles verboten. Dann wird nur erlaubt, was die Werft braucht.

**13. Gleicher Angriff aus dem Büro**
```
docker compose exec angreifer-innen timeout 5 smbclient -N //10.30.0.10/daten -c "ls"
```
5 Sekunden passiert nichts: Die Firewall blockiert den Angriff.

**14. Gleicher Angriff aus dem Internet**
```
docker compose exec angreifer-aussen timeout 5 smbclient -N //10.30.0.10/daten -c "ls"
```
Auch von außen kommt niemand mehr herein.

**15. Die Konstruktion kann arbeiten**
```
docker compose exec client-konstruktion smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"
```
Nur dieser PC darf die Pläne öffnen.

## Angriff erkennen

**16. Portscan starten**
```
docker compose exec angreifer-aussen nmap -n -Pn --max-retries 1 -p 1-100 10.10.0.2
```
Der Angreifer probiert 100 Ports der Firewall. Keiner antwortet.

**17. Alarme zeigen**
```
docker compose exec ids alarme
```
Suricata hat die Angriffe gemeldet, auch die blockierten. Ganz unten steht der Portscan.

## Beweis

**18. Pentest starten**
```
docker compose exec angreifer-innen pentest
```
Fünf Tests laufen automatisch, etwa 20 Sekunden. Am Ende steht „NEIN: kein Zugriff“.

Alle 6 Pentests im Vergleich: [Ergebnis](../05-dokumentation/ergebnis-beispiel.md)

## Wenn etwas hängt

Strg und C drücken und den Befehl wiederholen. Läuft ein Container nicht: `docker compose up -d`
