FROM debian:trixie-slim
RUN apt-get update && apt-get install -y --no-install-recommends samba busybox socat iproute2 \
    && rm -rf /var/lib/apt/lists/*
COPY smb.conf /etc/samba/smb.conf
COPY beispieldaten /beispieldaten
COPY start.sh /start.sh
CMD ["bash", "/start.sh"]
