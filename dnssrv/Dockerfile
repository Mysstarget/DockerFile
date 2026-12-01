# DNSSRV - Serveur DNS "Internet" (BIND9)
# IP cible : 192.168.100.10/24 - GW 192.168.100.254 (WANRTR)
FROM debian:bookworm-slim

LABEL description="DNSSRV - BIND9 autoritaire + résolveur restreint"

RUN apt-get update \
 && apt-get install -y --no-install-recommends bind9 bind9-dnsutils ca-certificates \
 && rm -rf /var/lib/apt/lists/* \
 && mkdir -p /var/cache/bind /var/log/named /run/named \
 && chown -R bind:bind /var/cache/bind /var/log/named /run/named

COPY --chown=root:bind config/named.conf         /etc/bind/named.conf
COPY --chown=root:bind config/named.conf.options /etc/bind/named.conf.options
COPY --chown=root:bind config/named.conf.local   /etc/bind/named.conf.local
COPY --chown=root:bind config/zones/             /etc/bind/zones/

RUN chmod 640 /etc/bind/named.conf* /etc/bind/zones/* \
 && named-checkconf -z /etc/bind/named.conf

EXPOSE 53/udp 53/tcp

HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
  CMD dig @127.0.0.1 worldskills.org SOA +short || exit 1

# -g : premier plan + logs sur stderr ; -u bind : pas de root après bind du port 53
CMD ["/usr/sbin/named", "-g", "-u", "bind", "-c", "/etc/bind/named.conf"]
