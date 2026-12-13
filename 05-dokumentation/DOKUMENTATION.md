# Dokumentation Projektaufgabe 1

Modul B5.4.1 Informationssicherheit, HTW Berlin, WiSe 2026/27

## 1. Aufgabe

Gefordert sind ein Access Point, eine Firewall mit drei Skripten, ein IDS, sechs Pentests und eine Dokumentation.
Als Firma dient die erfundene Werft SWDS.

## 2. Unsere Frage

Unsere Belegarbeit beschreibt, wie Ransomware von einem Büro-PC bis zur Produktionsplanung kommt.
Das Projekt prüft den technischen Teil davon:

**Kann eine Firewall verhindern, dass ein Angreifer aus dem Büro oder dem Internet die Produktion erreicht?**

## 3. Docker statt Raspberry Pi

Wir haben keinen Raspberry Pi. Deshalb übernimmt ein Docker-Container seine Rolle.

| Teil | Im Labor | Gleich wie auf dem Pi? |
|---|---|---|
| DHCP und DNS | dnsmasq | ja, gleiches Programm |
| NAT und Firewall | iptables | ja, gleiche Befehle |
| IDS | Suricata | ja, gleiches Programm |
| WLAN-Funk | Docker-Netz | **nein**, nur nachgebildet |

Nicht geprüft haben wir deshalb WLAN-Verschlüsselung, Reichweite und Leistung.

## 4. Aufbau

Der Netzplan der Werft zeigt die Bereiche Betrieb und Produktion mit je einer Firewall.
Wir bilden beide Firewalls vereinfacht mit **einer** Firewall und drei Netzen ab.
Die Server sind Linux-Container mit Testdaten, keine Windows-Server.

Die Belegarbeit hat ein flaches Netz angenommen. Der Netzplan zeigt aber getrennte Bereiche.
Eine Trennung schützt nur mit passenden Regeln. Genau das zeigt der Vergleich: Im Modus „offen“ sind die Netze getrennt,
und der Angreifer kommt trotzdem an die Pläne.

## 5. Firewall

Das Prinzip heißt **erst alles verbieten, dann einzeln erlauben**. Jede erlaubte Verbindung hat einen Grund.
Die Liste steht in [Phase 2](../02-firewall/README.md).

## 6. IDS

Suricata hört auf allen drei Anschlüssen der Firewall mit. Es meldet nur und blockiert nicht.
Unsere fünf Regeln stehen in [Phase 3](../03-ids/README.md).

## 7. Ergebnisse

Alle Werte stammen aus unserem Testlauf: [vollständige Tabelle](ergebnis-beispiel.md).

| | offen | geschlossen | unternehmen |
|---|---|---|---|
| Plan von außen kopiert | **ja** | nein | nein |
| Plan von innen kopiert | **ja** | nein | nein |
| Offene Ports der Produktion, von innen | 3 | 0 | 0 |
| Konstruktion kann arbeiten | ja | **nein** | ja |
| Angriff erkannt | ja | ja | ja |

Was wir daraus lernen:

1. **„Offen“ ist gefährlich.** Beide Angreifer konnten den Konstruktionsplan kopieren.
2. **„Geschlossen“ ist sicher, aber unbrauchbar.** Auch die Mitarbeitenden kommen nicht mehr ins Internet.
3. **„Unternehmen“ ist der beste Kompromiss.** Der Angreifer kommt nicht zur Produktion, die Arbeit geht weiter.
4. **Das IDS meldet auch blockierte Angriffe.** So merkt die Firma früh, dass jemand sucht.

## 8. Was noch nicht gut ist

- **Der Server im Betrieb bleibt von innen immer erreichbar**, sogar im Modus „geschlossen“. Angreifer und Server sind
  im selben Netz, der Verkehr läuft nicht über die Firewall.
  *Lösung:* Server in ein eigenes Netz stellen und Geräte im WLAN voneinander trennen.
- **Die Firewall erkennt den Konstruktions-PC nur an seiner IP-Adresse.** Ein Angreifer im selben Netz kann sie fälschen.
  *Lösung:* Anmeldung am Netz mit 802.1X und Anmeldung am Server.
- **Ist der Konstruktions-PC selbst infiziert, hilft die Firewall nicht.** Sein Weg zu den Plänen ist erlaubt.
  *Lösung:* minimale Rechte und Backups, die getrennt aufbewahrt werden.
- **Im Modus „unternehmen“ verrät `traceroute` von außen noch die Adresse der Firewall.** Die Netze dahinter bleiben
  verborgen. *Lösung:* diese Antworten nach außen sperren.
- **Die Dateifreigabe hat kein Passwort.** Das ist im Labor Absicht.
- **Angreifer von außen kennen im Labor den Weg ins interne Netz.** Im echten Internet werden private Adressen nicht
  weitergeleitet. Der Test von außen ist also strenger als die Wirklichkeit.

## 9. Fazit

Ja, die Firewall konnte in unserem Test beide Angreifer von der Produktion fernhalten. Wichtig sind nicht nur getrennte
Netze, sondern auch passende Regeln. Firewall und IDS ergänzen sich: Die eine blockiert, das andere meldet.
Gegen Ransomware reicht das allein nicht. Backups, Updates und Schulungen bleiben nötig.

## 10. Quellen

- Vorlesung Informationssicherheit, HTW Berlin, WiSe 2026/27: Woche 2 (Firma SWDS) und Woche 6 (Projektaufgabe 1)
- „Informationen Werft“, Kursunterlagen: IT-Systeme und Netzplan
- Handbücher der Programme: [Suricata](https://docs.suricata.io), [iptables](https://www.netfilter.org),
  [dnsmasq](https://thekelleys.org.uk/dnsmasq/doc.html), [nmap](https://nmap.org/book/man.html),
  [Docker Compose](https://docs.docker.com/compose/)
