#!/bin/sh
set -e
# Au premier démarrage, le volume /var/lib/bind est vide : on y copie les zones de l'image.
# Ensuite on garde les zones signées et les clés DNSSEC du volume (le DS ne change pas).
if [ ! -f /var/lib/bind/zones/db.worldskills.org ]; then
    cp -a /opt/zones-init/. /var/lib/bind/zones/
fi
mkdir -p /var/lib/bind/keys
chown -R bind:bind /var/lib/bind
exec /usr/sbin/named -g -u bind -c /etc/bind/named.conf
