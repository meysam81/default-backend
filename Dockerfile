FROM ghcr.io/static-web-server/static-web-server:2@sha256:9816c7236b4ff2b591f0866870943efd56887803bf6fd4e7d7195790933b58d9

EXPOSE 8000

ENV SERVER_PORT=8000 \
    SERVER_LOG_LEVEL=info \
    SERVER_ERROR_PAGE_404=index.html \
    SERVER_FALLBACK_PAGE=index.html \
    SERVER_COMPRESSION_LEVEL=fastest \
    SERVER_LOG_REMOTE_ADDRESS=true \
    SERVER_HEALTH=true

COPY public/index.html /public
