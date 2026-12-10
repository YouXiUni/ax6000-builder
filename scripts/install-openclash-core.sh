#!/bin/bash
set -euo pipefail
# Redmi AX6000: AArch64. Keep the core inside the firmware overlay.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
core_sha=$(git ls-remote https://github.com/vernesong/OpenClash.git refs/heads/core | awk '{print $1}')
[[ "$core_sha" =~ ^[0-9a-f]{40}$ ]]
url="https://raw.githubusercontent.com/vernesong/OpenClash/${core_sha}/master/meta/clash-linux-arm64.tar.gz"
curl --fail --location --retry 5 "$url" -o "$tmp/core.tar.gz"
gzip -t "$tmp/core.tar.gz"
tar -xOzf "$tmp/core.tar.gz" clash > "$tmp/clash_meta"
readelf -h "$tmp/clash_meta" | grep -q 'Machine:.*AArch64'
install -Dm755 "$tmp/clash_meta" files/etc/openclash/core/clash_meta
mkdir -p files/usr/share/ax6000-builder
{
  echo "OpenClash core source: $url"
  sha256sum files/etc/openclash/core/clash_meta
} > files/usr/share/ax6000-builder/openclash-core.txt
