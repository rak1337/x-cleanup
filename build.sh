#!/usr/bin/env sh
# Assemble the landing page for x-cleanup.rakshak.dev into site-dist/.
set -eu
cd "$(dirname "$0")"
rm -rf site-dist
cp -R site site-dist
cp x-cleanup.js site-dist/x-cleanup.js
node scripts/write-version.mjs site-dist "$(cat VERSION)"
