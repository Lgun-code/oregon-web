FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates \
 && curl -fsSL -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
 && mkdir -p /usr/local/xray \
 && unzip -o /tmp/xray.zip -d /usr/local/xray \
 && chmod +x /usr/local/xray/xray \
 && rm /tmp/xray.zip
COPY entrypoint.sh /entrypoint.sh
COPY config.template.json /config.template.json
COPY www/ /www/
RUN chmod +x /entrypoint.sh
CMD ["/entrypoint.sh"]
