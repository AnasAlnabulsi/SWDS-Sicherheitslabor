#!/bin/bash
# Startet die Beispiel-Dienste eines Servers. ROLLE = betrieb | produktion | internet
set -e
# Dateien in /data sollen auf dem Laptop für alle lesbar und löschbar sein
umask 000
mkdir -p /data
cp -rn "/beispieldaten/$ROLLE/." /data/
chmod -R a+rwX /data

# Alles, was nicht im eigenen Netz liegt, geht über unsere Firewall
ip route del default 2>/dev/null || true
[ -z "$GATEWAY" ] || ip route add default via "$GATEWAY"

case "$ROLLE" in
  internet)   busybox httpd -p 80 -h /data ;;
  betrieb)    busybox httpd -p 80 -h /data ;;      # Buchhaltung im Browser
  produktion) busybox httpd -p 8080 -h /data ;;    # CNC-Status im Browser
esac
if [ "$ROLLE" != internet ]; then
  # Platzhalter für den Fernwartungsport (TeamViewer 14 laut Systemliste der Werft)
  socat TCP-LISTEN:5938,fork,reuseaddr SYSTEM:'echo Fernwartung-Platzhalter' &
  exec smbd --foreground --no-process-group
fi
exec sleep infinity
