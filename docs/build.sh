#!/bin/sh
# Builds hemopedia's own docs site into site (or $1): the README, the guides and every package's
# API, with an MCP page for the server at hemopedia.blooddocs.dev/docs/mcp. Run it from anywhere;
# it builds the command first unless $HEMOPEDIA names one.
set -eu
cd "$(dirname "$0")/.."
if [ -z "${HEMOPEDIA:-}" ]; then
  blood pkg fetch >/dev/null
  blood build hemopedia_cli.main -o hemopedia >/dev/null
  HEMOPEDIA=./hemopedia
fi
"$HEMOPEDIA" . "${1:-site}" --repo https://github.com/dbettin/hemopedia ${REV:+--rev "$REV"} \
  --guide docs/document.md --guide docs/guides.md --guide docs/agents.md \
  --guide docs/layout.md --guide docs/examples.md --guide docs/badge.md \
  --mcp-url https://hemopedia.blooddocs.dev/docs/mcp
