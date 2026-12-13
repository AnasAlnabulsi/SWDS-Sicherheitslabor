#!/bin/bash
# Live-Demo für die Präsentation (Mac und Linux):  bash 05-dokumentation/demo.sh
cd "$(dirname "$0")/.." || exit 1
schritt() { echo; read -rp "Weiter mit Enter "; clear; echo "=== $1 ==="; echo; }
labor() { echo "> docker compose exec $*"; docker compose exec -T "$@" < /dev/null; }

ANZAHL=$(docker compose ps --status running --services | wc -l | tr -d ' ')
[ "$ANZAHL" = 8 ] || { echo "Es laufen nur $ANZAHL von 8 Containern. Bitte zuerst: docker compose up -d"; exit 1; }
echo "SWDS-Sicherheitslabor: Live-Demo. Alle 8 Container laufen."

schritt "1. OHNE SCHUTZ: Der Angreifer im Büro liest den geheimen Plan"
labor firewall modus offen
labor angreifer-innen smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"

schritt "2. MIT SCHUTZ: Der gleiche Angriff mit unseren Firewall-Regeln"
labor firewall modus unternehmen
if labor angreifer-innen timeout 5 smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"; then
  echo "ACHTUNG: Der Angriff hat funktioniert!"
else
  echo "KEINE VERBINDUNG: Die Firewall hat den Angriff blockiert."
fi

schritt "3. DIE ARBEIT GEHT WEITER: Die Konstruktion öffnet ihre Pläne"
labor client-konstruktion smbclient -N //10.30.0.10/daten -c "get konstruktionsplan.txt -"

schritt "4. DER ALARM: Suricata hat den Angriff gemeldet"
labor ids alarme 4
echo; echo "Ende der Demo. Die Firewall steht auf: unternehmen"
