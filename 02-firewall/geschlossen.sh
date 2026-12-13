#!/bin/bash
# Skript 2: GESCHLOSSEN - nichts ist erlaubt. Sehr sicher, aber niemand kann arbeiten.
. /firewall/gemeinsam.sh

# Die Grundregel DROP ist schon gesetzt. Nur die Firewall darf noch mit sich selbst sprechen.
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT
