#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
revision=c802c30cc138dcbcbcedde3929ea3cf59048f165
git init -q "$tmp"
git -C "$tmp" fetch -q --depth 1 https://github.com/LinuxKernelBuilder/openkylin-rootfs "$revision"
git -C "$tmp" checkout -q --detach FETCH_HEAD
test "$(git -C "$tmp" rev-parse HEAD)" = "$revision"
"$tmp/scripts/platform-source.sh" "$@"
