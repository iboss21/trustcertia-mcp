#!/bin/bash
# Builds the ZIP for platform.openai.com/plugins: portable plugin.json, mcp.json, skills and assets only.
# No Claude/Cursor manifests, no commands, no hooks, no credentials.
set -e
cd "$(dirname "$0")/../plugins/trustcertia"
mkdir -p ../../dist && rm -f ../../dist/trustcertia-openai.zip
zip -qr ../../dist/trustcertia-openai.zip plugin.json mcp.json skills assets -x '*.DS_Store'
unzip -l ../../dist/trustcertia-openai.zip
