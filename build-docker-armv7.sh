#!/bin/bash
set -e

# Enable buildx (reuses the named builder on subsequent runs)
docker buildx create --use --name armv7-builder 2>/dev/null || docker buildx use armv7-builder

# Build for MikroTik armv7 architecture and load into the local image store
docker buildx build --platform linux/arm/v7 -t ccsx/cloudflared-ccsx:latest --load .

# Publish to the registry
docker push ccsx/cloudflared-ccsx:latest

# Export .tar for import into RouterOS via Files (/container add file=...)
docker save ccsx/cloudflared-ccsx:latest -o cloudflared-ccsx.tar
