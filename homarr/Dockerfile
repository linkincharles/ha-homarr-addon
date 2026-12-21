ARG BUILD_FROM=ghcr.io/homarr-labs/homarr:v2.17.1
FROM ${BUILD_FROM}

COPY ha-options.mjs /app/ha-options.mjs
COPY ha-entrypoint.sh /app/ha-entrypoint.sh

RUN sed -i 's/\r$//' /app/ha-entrypoint.sh /app/ha-options.mjs && \
    chmod +x /app/ha-entrypoint.sh && \
    sed -i 's|^dir /appdata/redis|dir /data/appdata/redis|' /app/redis.conf

ENTRYPOINT ["/app/ha-entrypoint.sh"]
CMD ["sh", "run.sh"]
