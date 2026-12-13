# Phase 0: Vorbereitung

**Ziel:** Das Labor läuft auf jedem Laptop im Team gleich.

## Begriffe

| Wort | Erklärung |
|---|---|
| Container | Ein kleiner, abgetrennter Computer, der auf eurem Laptop läuft |
| Image | Die Vorlage, aus der ein Container entsteht |
| Docker Compose | Startet mehrere Container mit einem Befehl. Der Plan steht in `docker-compose.yml` |
| Netz (Subnetz) | Eine Gruppe von Geräten, die direkt miteinander sprechen können |

## Welche Container gibt es?

| Container | Rolle |
|---|---|
| `firewall` | ersetzt den Raspberry Pi: Access Point und Firewall |
| `ids` | Suricata, hört auf der Firewall mit |
| `server-betrieb` | Buchhaltung und Dateiablage |
| `server-produktion` | CNC-Status und Konstruktionspläne |
| `client-konstruktion` | normaler Arbeitsplatz |
| `internet-server` | steht für eine Webseite im Internet |
| `angreifer-aussen` | Kali Linux im Internet |
| `angreifer-innen` | Kali Linux im Büronetz, zum Beispiel nach einer Phishing-Mail |

Die Server sind einfache Linux-Container mit erfundenen Daten. Sie ersetzen die Windows-Server aus dem Netzplan.

## Ausprobieren

```
docker compose up -d --build
docker compose ps
docker compose exec client-konstruktion curl http://www.lieferant.example
```

Der letzte Befehl zeigt die „Webseite im Internet“. Der Arbeitsplatz kommt also durch die Firewall nach draußen.

## Gut zu wissen

- Das Labor hat keinen Zugang zum echten Internet. Angriffe bleiben im Labor.
- Die Dateifreigabe hat absichtlich kein Passwort. So sieht man, was allein die Firewall bewirkt.
  In einer echten Firma wäre das ein schwerer Fehler.

**Fertig, wenn:** alle 8 Container „Up“ zeigen und die Webseite erscheint.

Weiter mit [Phase 1: Access Point](../01-access-point/README.md)
