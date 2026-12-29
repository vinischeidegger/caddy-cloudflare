ARG CADDY_VERSION=2.11.9
ARG CLOUDFLARE_VERSION=0.2.4

ARG CADDY_BUILDER_IMAGE=caddy:2.11.9-builder@sha256:409a9e515de42fb07fda78ac23b0c37f75d6a039858c399cad3de5c1c97eeeeb
ARG CADDY_RUNTIME_IMAGE=caddy:2.11.9@sha256:ba5419d52b77fc3e52d78418342ed27f009d9d36dbae790d12a5dfbbde1b4ab7

FROM ${CADDY_BUILDER_IMAGE} AS builder

ARG CLOUDFLARE_VERSION

RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare@v${CLOUDFLARE_VERSION}

FROM ${CADDY_RUNTIME_IMAGE}

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
