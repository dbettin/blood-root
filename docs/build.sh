#!/bin/sh
# Builds vials-docs' own docs site into site (or $1): the README, the guides and every package's
# API, with an MCP page for the server at vials.blooddocs.dev/docs/mcp. Run it from anywhere;
# it builds the command first unless $VIALS_DOCS names one.
set -eu
cd "$(dirname "$0")/.."
if [ -z "${VIALS_DOCS:-}" ]; then
  blood pkg fetch >/dev/null
  blood build vials_docs.cli.main -o vials-docs >/dev/null
  VIALS_DOCS=./vials-docs
fi
"$VIALS_DOCS" . "${1:-site}" --repo https://github.com/dbettin/blood-root --title "Vials Docs" ${REV:+--rev "$REV"} \
  --guide docs/document.md --guide docs/guides.md --guide docs/agents.md \
  --guide docs/layout.md --guide docs/examples.md --guide docs/badge.md \
  --logo docs/assets/logo.svg --suite vials-docs --mcp-url https://vials.blooddocs.dev/docs/mcp --source docs/build.sh
