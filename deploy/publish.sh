#!/usr/bin/env bash
set -euo pipefail

source_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
public_dir=/srv/marioalemi
install -d -m 0755 "$public_dir"
release_dir=$(mktemp -d "$public_dir/release.XXXXXXXX")
next_link="$release_dir.link"
cleanup() {
    rm -f -- "$next_link"
    rm -rf -- "$release_dir"
}
trap cleanup EXIT

chmod 0755 "$release_dir"
install -d -m 0755 "$release_dir/olav-ullaland"
install -m 0644 "$source_dir/index.html" "$source_dir/mario-alemi-sghembo.jpeg" "$release_dir/"
install -m 0644 "$source_dir/olav-ullaland/index.html" "$source_dir/olav-ullaland/olav-ullaland.png" "$release_dir/olav-ullaland/"

install -d -m 0755 "$release_dir/audio"
podcast=audio/ai-with-ai-3-20.mp3
if cmp -s "$source_dir/$podcast" "$public_dir/site/$podcast"; then
    ln -- "$public_dir/site/$podcast" "$release_dir/$podcast"
else
    install -m 0644 "$source_dir/$podcast" "$release_dir/$podcast"
fi

ln -s -- "$(basename -- "$release_dir")" "$next_link"
mv -Tf -- "$next_link" "$public_dir/site"
trap - EXIT
printf 'Published %s\n' "$release_dir"
