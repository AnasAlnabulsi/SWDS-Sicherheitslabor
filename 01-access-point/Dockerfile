FROM debian:trixie-slim
RUN apt-get update && apt-get install -y --no-install-recommends iptables iproute2 conntrack dnsmasq tcpdump \
    && rm -rf /var/lib/apt/lists/*
COPY 01-access-point/start.sh /start.sh
COPY 02-firewall/modus.sh /usr/local/bin/modus
RUN chmod +x /usr/local/bin/modus
CMD ["bash", "/start.sh"]
