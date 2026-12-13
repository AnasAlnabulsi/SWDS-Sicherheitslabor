#!/bin/bash
# Skript 1: OFFEN - alles ist erlaubt. Nur zum Vergleich, niemals in echt benutzen!
. /firewall/gemeinsam.sh

iptables -P INPUT ACCEPT       # Verkehr zur Firewall selbst
iptables -P FORWARD ACCEPT     # Verkehr durch die Firewall hindurch
iptables -P OUTPUT ACCEPT      # Verkehr von der Firewall nach außen
