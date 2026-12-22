ARG BUILD_FROM=ghcr.io/alexxit/go2rtc:1.11.0
FROM ${BUILD_FROM}

COPY ha-entrypoint.sh /usr/local/bin/ha-entrypoint.sh

RUN sed -i 's/\r$//' /usr/local/bin/ha-entrypoint.sh && \
    chmod +x /usr/local/bin/ha-entrypoint.sh

WORKDIR /data
ENTRYPOINT ["/sbin/tini", "--", "/usr/local/bin/ha-entrypoint.sh"]
CMD []
