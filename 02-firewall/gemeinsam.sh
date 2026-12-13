#!/bin/bash
# Wird von allen drei Skripten geladen: Namen der Netze und ein sauberer Anfang.
set -e

# Docker vergibt die Namen eth0, eth1, eth2 zufällig. Deshalb suchen wir sie über die IP-Adresse.
anschluss() { ip -o -4 addr show | awk -v ip="$1/" 'index($4, ip) == 1 { print $2 }'; }
INTERNET=$(anschluss 10.10.0.2)
BETRIEB=$(anschluss 10.20.0.2)
PRODUKTION=$(anschluss 10.30.0.2)

SERVER_PRODUKTION=10.30.0.10
PC_KONSTRUKTION=10.20.0.50

# Während des Umbaus alles sperren, dann alte Regeln löschen
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT DROP
iptables -F INPUT
iptables -F FORWARD
iptables -F OUTPUT

# NAT: Interne Geräte gehen mit der Adresse der Firewall ins Internet (wie beim Router zu Hause)
iptables -t nat -F POSTROUTING
iptables -t nat -A POSTROUTING -s 10.20.0.0/24 -o "$INTERNET" -j MASQUERADE
iptables -t nat -A POSTROUTING -s 10.30.0.0/24 -o "$INTERNET" -j MASQUERADE
