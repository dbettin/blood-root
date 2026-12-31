#!/bin/sh
# Builds bloodroot's own docs site into site (or $1): the README, the guides and every package's
# API, with an MCP page for the server at bloodroot.blooddocs.dev/docs/mcp. Run it from anywhere;
# it builds the command first unless $BLOODROOT names one.
set -eu
cd "$(dirname "$0")/.."
if [ -z "${BLOODROOT:-}" ]; then
  blood pkg fetch >/dev/null
  blood build bloodroot.cli.main -o bloodroot >/dev/null
  BLOODROOT=./bloodroot
fi
"$BLOODROOT" . "${1:-site}" --repo https://github.com/dbettin/blood-root --title Bloodroot ${REV:+--rev "$REV"} \
  --guide docs/document.md --guide docs/guides.md --guide docs/agents.md \
  --guide docs/layout.md --guide docs/examples.md --guide docs/badge.md \
  --logo docs/assets/logo.svg --mcp-url https://bloodroot.blooddocs.dev/docs/mcp
