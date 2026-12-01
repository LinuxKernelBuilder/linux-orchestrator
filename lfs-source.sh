#!/usr/bin/env bash
set -euo pipefail
id=${1:?Actions run id} revision=${2:?producer commit} dest=${3:?new directory}
[[ $id =~ ^[1-9][0-9]*$ && $revision =~ ^[0-9a-f]{40}$ ]]
producer=LinuxKernelBuilder/linux-lfs-builder
gh api "repos/$producer/actions/runs/$id" | jq -e --arg rev "$revision" --arg repo "$producer" '
  .repository.full_name==$repo and .path==".github/workflows/baseline.yml" and
  .head_repository.full_name==$repo and .head_sha==$rev and .conclusion=="success"'
mkdir "$dest"
gh run download -R "$producer" "$id" -n lfs-amd64 -D "$dest"
cd "$dest"
grep -Ex '[0-9a-f]{64}  lfs-amd64.tar.zst' SHA256SUMS | sha256sum -c -
