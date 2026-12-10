#!/bin/bash
set -euo pipefail
# Run from the OpenWrt source root before feeds update/install.
sed -i '/^src-git\(-full\)\? passwall_packages /d; /^src-git\(-full\)\? passwall_luci /d; /^src-git\(-full\)\? openclash /d' feeds.conf.default
tmp=$(mktemp)
cat > "$tmp" <<'EOF'
src-git passwall_packages https://github.com/Openwrt-Passwall/openwrt-passwall-packages.git;main
src-git passwall_luci https://github.com/Openwrt-Passwall/openwrt-passwall.git;main
src-git openclash https://github.com/vernesong/OpenClash.git;master
EOF
cat feeds.conf.default >> "$tmp"
mv "$tmp" feeds.conf.default
