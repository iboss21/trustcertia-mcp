#!/bin/bash
# Builds the ZIP for platform.openai.com/plugins: portable plugin.json, mcp.json, skills and assets only.
# The repository's mcp.json holds only remote-server fields (the Claude directory requires that);
# the OpenAI schema and its no-auth block are added here, inside the ZIP only.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
cd "$ROOT/plugins/trustcertia"
cp -R plugin.json skills assets "$TMP/"
python3 - "$TMP/mcp.json" <<'PY'
import json,sys
src=json.load(open("mcp.json"))
for s in src["mcpServers"].values(): s["extensions"]={"com.openai":{"auth":{"type":"none"}}}
src={"$schema":"https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",**src}
open(sys.argv[1],"w").write(json.dumps(src,indent=2)+"\n")
PY
mkdir -p "$ROOT/dist" && rm -f "$ROOT/dist/trustcertia-openai.zip"
(cd "$TMP" && zip -qr "$ROOT/dist/trustcertia-openai.zip" plugin.json mcp.json skills assets -x '*.DS_Store')
rm -rf "$TMP"
unzip -l "$ROOT/dist/trustcertia-openai.zip" | tail -1
