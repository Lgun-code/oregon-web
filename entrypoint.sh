#!/bin/sh
set -e
PORT_VAL="${PORT:-8080}"
if [ -z "$UUID" ]; then echo "UUID env var is required" >&2; exit 1; fi
sed -e "s/__PORT__/${PORT_VAL}/g" -e "s/__UUID__/${UUID}/g" /config.template.json > /config.json
busybox httpd -p 8081 -h /www
exec /usr/local/xray/xray run -config /config.json
