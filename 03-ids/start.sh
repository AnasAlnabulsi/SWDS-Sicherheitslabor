#!/bin/bash
# Startet Suricata auf allen drei Anschlüssen der Firewall.
set -e
# Dateien in /data sollen auf dem Laptop für alle lesbar und löschbar sein
umask 000
mkdir -p /data
rm -f /run/suricata.pid
ARGS=()
for karte in $(ip -o -4 addr show | awk '$4 ~ /^10\.(10|20|30)\.0\.2\// { print $2 }'); do
  ARGS+=("-i" "$karte")
done
suricata -T -c /etc/suricata/suricata.yaml -l /tmp     # Regeln zuerst prüfen
touch /data/eve.json
chmod -R a+rwX /data
exec suricata -c /etc/suricata/suricata.yaml -l /data -k none --pidfile /run/suricata.pid "${ARGS[@]}"
