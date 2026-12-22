ARG BUILD_FROM=ghcr.io/termix-ssh/termix:26.12.2
FROM ${BUILD_FROM}

COPY ha-options.mjs /app/ha-options.mjs
COPY ha-entrypoint.sh /app/ha-entrypoint.sh

RUN sed -i 's/\r$//' /app/ha-entrypoint.sh /app/ha-options.mjs && \
    chmod +x /app/ha-entrypoint.sh

ENTRYPOINT ["/app/ha-entrypoint.sh"]
CMD ["/entrypoint.sh"]
