# Phase 2: Firewall

**Ziel:** Drei Skripte zeigen den Unterschied zwischen keinem, vollem und sinnvollem Schutz.

## Begriffe

| Wort | Erklärung |
|---|---|
| Firewall | Entscheidet, welcher Verkehr durchgeht |
| Port | Eine „Tür“ für einen Dienst, zum Beispiel 443 für sichere Webseiten |
| iptables | Das Programm, mit dem Linux Firewall-Regeln setzt |
| INPUT | Verkehr **zur** Firewall selbst |
| FORWARD | Verkehr **durch** die Firewall in ein anderes Netz |
| OUTPUT | Verkehr, den die Firewall selbst sendet |
| ACCEPT / DROP | durchlassen / ohne Antwort wegwerfen |

## Die drei Skripte

| Skript | Was passiert? | Wofür? |
|---|---|---|
| `offen.sh` | alles erlaubt | nur zum Vergleich |
| `geschlossen.sh` | alles verboten | zeigt: sicher, aber niemand kann arbeiten |
| `unternehmen.sh` | nur das Nötige erlaubt | unsere Lösung für SWDS |

`gemeinsam.sh` wird von allen drei benutzt. `modus.sh` wechselt zwischen ihnen.

## Was braucht die Werft?

Wir verbieten zuerst alles. Dann erlauben wir nur, was eine Aufgabe in der Firma braucht.

| Von | Nach | Port | Warum? |
|---|---|---|---|
| Betrieb | Internet | 80, 443 | Webseiten |
| Betrieb | Internet | 587, 993 | E-Mail senden und lesen |
| Betrieb | Firewall | 67, 53 | Adresse holen, Namen auflösen |
| Betrieb | Firewall | Ping | Fehler suchen, höchstens 5 pro Sekunde |
| Produktion | Firewall | 53 | Namen auflösen |
| nur PC Konstruktion | Server Produktion | 445 | Konstruktionspläne öffnen |

| Verboten | Warum? |
|---|---|
| Internet → Werft | Kein Dienst muss von außen erreichbar sein |
| Produktion → Internet | Dort laufen alte Systeme (Windows 7, Server 2012 R2) |
| Port 5938 (TeamViewer) | Alte Version 14, Fernwartung nur nach Freigabe |
| Restlicher Betrieb → Produktion | Ein infizierter Büro-PC soll die Produktion nicht erreichen |

Diese Liste ist unsere Annahme auf Basis der Firmenunterlagen. In einer echten Firma fragt man jede Abteilung.

## Ausprobieren

```
docker compose exec firewall modus offen
docker compose exec angreifer-innen curl -m 3 http://10.30.0.10:8080
```
Erwartet: Die Seite „CNC-Status“ erscheint. Der Angreifer ist in der Produktion.

```
docker compose exec firewall modus unternehmen
docker compose exec angreifer-innen curl -m 3 http://10.30.0.10:8080
```
Erwartet: `timed out`. Die Firewall blockiert.

```
docker compose exec client-konstruktion smbclient -N //produktion.swds.lan/daten -c "ls"
```
Erwartet: Die Dateien werden angezeigt. Die Konstruktion kann weiterarbeiten.

Regeln mit Zählern ansehen: `docker compose exec firewall iptables -L FORWARD -v -n`

**Fertig, wenn:** ihr jede Regel in `unternehmen.sh` mit einem Satz erklären könnt.

Weiter mit [Phase 3: IDS](../03-ids/README.md)
