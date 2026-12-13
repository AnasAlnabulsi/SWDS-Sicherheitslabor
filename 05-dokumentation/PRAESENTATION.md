# Präsentation und Live-Demo

Geplant für etwa 10 Minuten. Die genaue Zeit bitte mit den Dozenten klären.

## Vorher (30 Minuten vor dem Termin)

- [ ] Laptop am Strom, VPN aus, Docker Desktop läuft
- [ ] `docker compose up -d`, dann `docker compose ps`: 8 Container „Up“
- [ ] Einmal alle 6 Pentests laufen lassen, damit `ERGEBNIS.md` fertig ist
- [ ] Schrift im Terminal groß stellen
- [ ] Notfallplan: [ergebnis-beispiel.md](ergebnis-beispiel.md) offen haben, falls Docker streikt

## Ablauf

| Zeit | Person | Inhalt |
|---|---|---|
| 0–2 | 1 | Die Werft, unsere Frage, warum Docker statt Raspberry Pi |
| 2–4 | 2 | Aufbau und die drei Firewall-Skripte |
| 4–6 | 3 | Suricata und unsere fünf Regeln |
| 6–9 | 4 | Live-Demo |
| 9–10 | 1 | Ergebnis, Grenzen, Fazit |

## Live-Demo

**1. Ohne Schutz: Der Angreifer klaut den Plan**

```
docker compose exec firewall modus offen
docker compose exec angreifer-innen smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"
```
Sagen: „Der Angreifer sitzt im Büronetz, zum Beispiel nach einer Phishing-Mail. Ohne Regeln liest er den geheimen Plan.“

**2. Mit unseren Regeln: Der Angriff scheitert**

```
docker compose exec firewall modus unternehmen
docker compose exec angreifer-innen timeout 5 smbclient -N //10.30.0.10/daten -c "ls"
```
Sagen: „Gleicher Angriff, aber keine Verbindung.“ Nach 5 Sekunden bricht der Befehl ab.

**3. Die Arbeit geht weiter**

```
docker compose exec client-konstruktion smbclient -N //10.30.0.10/daten -c "ls"
```
Sagen: „Die Konstruktion darf weiter an die Pläne. Das ist der Unterschied zu ‚alles zu‘.“

**4. Der Alarm**

```
docker compose exec ids alarme 5
```
Sagen: „Die Firewall hat blockiert, und Suricata hat den Versuch gemeldet.“

## Mögliche Fragen

**Warum kein Raspberry Pi?**
Wir hatten keinen. DHCP, DNS, NAT, Firewall und IDS nutzen die gleichen Programme. Nur der Funk fehlt.

**Was ist der Unterschied zwischen Firewall und IDS?**
Die Firewall blockiert, das IDS meldet.

**Warum sieht Suricata Pakete, die die Firewall blockiert?**
Suricata liest direkt an der Netzwerkkarte mit. Das passiert, bevor iptables entscheidet.

**Warum DROP und nicht REJECT?**
Bei DROP bekommt der Angreifer keine Antwort. Das macht Scans langsamer. REJECT wäre bei der Fehlersuche bequemer.

**Warum ist der Server im Betrieb von innen immer offen?**
Er ist im selben Netz wie der Angreifer. Der Verkehr läuft nicht über die Firewall. Er braucht ein eigenes Netz.

**Eure Belegarbeit nimmt ein flaches Netz an. Der Netzplan zeigt aber zwei Firewalls?**
Stimmt, das haben wir im Projekt korrigiert. Eine Trennung ohne gute Regeln hilft aber nicht, das zeigt der Modus „offen“.

**Stoppt das Ransomware?**
Es stoppt die Ausbreitung vom Büro in die Produktion. Die Phishing-Mail selbst stoppt es nicht.
