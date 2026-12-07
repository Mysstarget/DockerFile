# DNSSRV - DNS public du site Internet (BIND9) - SAE 501 Groupe 4
# VM : Debian 13, Proxmox rt-prox04 - IP 8.8.4.1/24 - GW 8.8.4.254 (WANRTR)
# Zones : worldskills.org + vue publique de wsl2025.org, signées en DNSSEC
FROM debian:trixie-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends bind9 bind9-dnsutils ca-certificates \
 && rm -rf /var/lib/apt/lists/* \
 && mkdir -p /var/lib/bind/zones /var/lib/bind/keys /var/cache/bind /run/named \
 && chown -R bind:bind /var/lib/bind /var/cache/bind /run/named

COPY --chown=root:bind config/named.conf config/named.conf.options config/named.conf.local /etc/bind/
# Fichiers de zone dans /var/lib/bind : BIND doit pouvoir y écrire les versions signées
COPY --chown=bind:bind config/zones/ /var/lib/bind/zones/
COPY --chown=bind:bind config/zones/ /opt/zones-init/
COPY --chmod=755 entrypoint.sh /entrypoint.sh

RUN chmod 640 /etc/bind/named.conf* \
 && named-checkconf -z /etc/bind/named.conf

EXPOSE 53/udp 53/tcp

HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
  CMD dig @127.0.0.1 worldskills.org SOA +short || exit 1

ENTRYPOINT ["/entrypoint.sh"]
