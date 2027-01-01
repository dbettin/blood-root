# Serve the docs to an agent

Every set of pages `vials-docs` writes comes with an MCP server. An agent connected to it can search the docs, look up an item with its exact signature, doc comment and example, and read a whole page. The server runs on your web server next to the pages, on the reader's own machine, or both.

Every site also gets an MCP page, linked from each page's footer. It tells readers how to add the server to OpenCode, Amp, Claude Code, Grok Build, VS Code, Codex and other clients. [This site's MCP page](https://vials.blooddocs.dev/docs/mcp.html) is one.

| Tool | What it returns |
|---|---|
| `search_api` | Items and guide sections whose name or doc has every word of the query, best first, with each signature and first sentence |
| `lookup_api` | A guide section by its name from `search_api`, or items by full name, or by the end of one such as `Client.call`: signature, whole doc comment, fields, methods and example |
| `read_api` | One package's or guide's whole page. `index` is the overview |

## Host it with the pages

`vials-docs serve OUT` serves the pages in `OUT` over HTTP, with the MCP server at `/docs/mcp`:

```sh
vials-docs ../mylib site --guide docs/start.md --mcp-url https://docs.example.com/docs/mcp
vials-docs serve site --port 8000 --host docs.example.com
```

`--mcp-url` puts the server's address on the MCP page, with a command for each client. Pass the address readers will use, which is the site's address with `/docs/mcp` on the end.

| Flag | What it does |
|---|---|
| `OUT` | The pages to serve. The default is `docs/api` |
| `--port PORT` | The port to listen on. The default is `$PORT`, else 8000 |
| `--host NAME` | A host name readers reach the site by. Repeat it for each one. With any, the server listens on every interface and the MCP server refuses requests for other names. Without, it listens on `127.0.0.1` only |

It speaks plain HTTP, so put it behind a proxy that adds HTTPS, such as Caddy. The MCP server speaks MCP 2026-07-28, where every request stands alone, and needs no sign-in.

## Run it on the reader's machine

`vials-docs mcp OUT` is the same server over stdio, for the pages in `OUT`. Add it to your agent like any stdio server:

```sh
claude mcp add mylib-docs -- /path/to/vials-docs mcp /path/to/mylib/docs/api
```

It reads whatever `vials-docs` wrote into `OUT`: the API reference, and the guides too when you passed `--guide`. `--markdown` is enough for it, since it reads only the Markdown and `index.json`.

## Add the tools to your own server

To give a server of your own the same tools, load the pages with `vials_docs.mcp.add_dir`. List `vials_docs.mcp.tools(...)` next to your tools, and pass a call to `vials_docs.mcp.call`, which returns `.None` for a tool that isn't one of its own. For a server of the docs alone, provide `vials_docs.mcp.Server(api, name)` as your `bloody.Handler`.

The Blood docs site does both. Its package site's server gives every community package that has an API reference the same tools. Each docs site made with `vials-docs` that it hosts, such as [mcp.blooddocs.dev](https://mcp.blooddocs.dev) and this one, has its own server at `/docs/mcp`.
