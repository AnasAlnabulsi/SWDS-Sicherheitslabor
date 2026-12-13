# Live-Vorführung am Board

Ein Laptop hängt am Board. Wir kommen nacheinander nach vorne, kopieren die Befehle aus unserer Anleitung und erklären,
was gerade passiert.

**Die Geschichte:** Wir fangen bei null an. Erst zeigen wir den Angriff **ohne** Schutz. Dann bauen wir den Schutz ein
und machen den gleichen Angriff noch einmal.

## Reihenfolge

| Nr. | Wer | Was passiert? | Firewall danach | Dauer |
|---|---|---|---|---|
| 1 | [Anas, Teil 1](anas.md) | Alles löschen, neu starten, Schutz ausschalten | offen | 2 Min. |
| 2 | [Marx, Teil 1](marx.md) | Das Netz zeigen, dann angreifen | offen | 3 Min. |
| 3 | [Mazen](mazen.md) | Schutz einschalten, Angriff wiederholen | unternehmen | 3 Min. |
| 4 | [Leho](leho.md) | Alarme zeigen, Portscan erkennen | unternehmen | 2 Min. |
| 5 | [Marx, Teil 2](marx.md#teil-2-pentest-und-ergebnis) | Pentest starten, alle 6 Ergebnisse zeigen | unternehmen | 2 Min. |
| 6 | [Anas, Teil 2](anas.md#teil-2-fazit) | Fazit und Fragen | unternehmen | 1 Min. |

## So liest man die Anleitungen

- **Befehl:** kopieren, ins Terminal einfügen, Enter drücken. Immer nur einen Befehl.
- **Das sieht man:** So sollte der Bildschirm aussehen.
- **Das passiert gerade:** Erklärung zum Verstehen.
- **Das sage ich:** Vorschlag, gern mit eigenen Worten.

## Vorbereitung am Laptop

**Am Tag davor, mit Internet:**

```
docker compose build
```

Damit ist alles vorbereitet. Beim Vorführen braucht ihr kein Internet mehr.
Danach **nicht** „Clean / Purge data“ in Docker Desktop und nicht `docker system prune` benutzen.

**30 Minuten vorher:**

- [ ] Docker Desktop läuft, VPN ist aus, Laptop am Strom
- [ ] Terminal im Projektordner öffnen (Ordner, in dem `docker-compose.yml` liegt), Schrift groß stellen
- [ ] Diese Anleitung im Browser auf GitHub öffnen, dort hat jeder Befehl einen Kopier-Knopf
- [ ] Folien-PDF offen haben: [Praesentation_Projektaufgabe1.pdf](../05-dokumentation/Praesentation_Projektaufgabe1.pdf)
- [ ] Den ganzen Ablauf einmal durchspielen

**Tipp:** Das Board zeigt nur das Terminal. Die Anleitung liest jeder auf dem Handy oder ausgedruckt mit.

## Wenn etwas schiefgeht

| Problem | Lösung |
|---|---|
| Ein Befehl hängt | Strg und C drücken, noch einmal versuchen |
| „no configuration file provided“ | Das Terminal ist im falschen Ordner |
| Ich weiß nicht, welcher Modus aktiv ist | `docker compose exec firewall modus` |
| Ein Container läuft nicht | `docker compose up -d` |
| Nichts geht mehr | Folie 9 im PDF zeigen und die Ergebnisse erklären |
