FROM debian:trixie-slim
RUN apt-get update && apt-get install -y --no-install-recommends suricata iproute2 python3 tzdata \
    && rm -rf /var/lib/apt/lists/*
COPY start.sh /start.sh
COPY alarme.py /usr/local/bin/alarme
RUN chmod +x /usr/local/bin/alarme
ENV TZ=Europe/Berlin
CMD ["bash", "/start.sh"]
