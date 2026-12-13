#!/bin/bash
# Wechselt den Firewall-Modus:  modus offen | geschlossen | unternehmen
set -e
umask 000  # Dateien in /data für alle lesbar
case "$1" in
  offen|geschlossen|unternehmen) ;;
  "") echo "Aktiver Modus: $(cat /data/modus.txt)"; exit 0 ;;
  *) echo "Bitte so benutzen: modus offen|geschlossen|unternehmen"; exit 1 ;;
esac
bash "/firewall/$1.sh"
conntrack -F >/dev/null 2>&1 || true     # alte Verbindungen vergessen, damit neue Regeln sofort gelten
echo "$1" > /data/modus.txt
iptables-save > "/data/regeln-$1.txt"
echo "$(date '+%F %T') $1" >> /data/verlauf.txt
echo "Firewall-Modus ist jetzt: $1"
