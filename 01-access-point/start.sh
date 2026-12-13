#!/bin/bash
# Startet den Access-Point-Teil und setzt den zuletzt gewählten Firewall-Modus.
set -e
# Dateien in /data sollen auf dem Laptop für alle lesbar und löschbar sein
umask 000
rm -f /run/bereit
mkdir -p /data
ip route del default 2>/dev/null || true
modus "$(cat /data/modus.txt 2>/dev/null || echo unternehmen)"
touch /data/dns-dhcp.log /data/dhcp-leases.txt
chmod -R a+rwX /data
touch /run/bereit
exec dnsmasq --keep-in-foreground --user=root
