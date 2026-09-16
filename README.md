# Caddy with Cloudflare DNS

Custom Caddy container image with the Cloudflare DNS provider module.

## Components

- Caddy: `2.11.4`
- Cloudflare DNS module: `0.2.4`
- Module: `github.com/caddy-dns/cloudflare`

The runtime image remains based on the official Caddy image. The Caddy
binary is replaced with one built by `xcaddy` with the Cloudflare DNS
provider enabled.

## Base images

Both builder and runtime base images are pinned by OCI index digest.

This keeps the source tags human-readable while preventing the build
from silently consuming different base image indexes.

Planned release platforms are:

- `linux/amd64`
- `linux/arm64`

The initial local validation is performed on `linux/amd64`.
Multi-platform builds will be validated by the release workflow before
publication.

## Build

For a local amd64 build:

    docker build \
      --platform linux/amd64 \
      -t caddy-cloudflare:test \
      .

## Validation

Verify the Caddy version:

    docker run --rm \
      --entrypoint caddy \
      caddy-cloudflare:test \
      version

Verify the Cloudflare DNS module:

    docker run --rm \
      --entrypoint caddy \
      caddy-cloudflare:test \
      list-modules

Inspect build dependencies:

    docker run --rm \
      --entrypoint caddy \
      caddy-cloudflare:test \
      build-info

## Releases

Release images will be published to GitHub Container Registry.

Release tags identify the Caddy and Cloudflare module versions.

Example:

    2.11.4-cloudflare0.2.4

Published release tags are immutable by convention.

Infrastructure must consume published images using both a human-readable
tag and an immutable manifest digest:

    ghcr.io/vinischeidegger/caddy-cloudflare:<tag>@sha256:<digest>

This repository builds container artifacts. Runtime Caddy configuration,
credentials, and homelab deployment definitions belong in the separate
`homelab` repository.
