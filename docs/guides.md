# Add your guides

Pass each guide with `--guide` and the pages become your project's whole docs site:

```sh
./bloodroot ../mylib site --guide docs/start.md --guide docs/errors.md --style ../mylib/site/style
```

The menu lists the guides in the order you pass them, above the packages. A guide's first `#` heading is its title. Your README is the home page.

Links between the guides, the README and your package folders open the page on the site. Images are copied next to the pages. Any other relative link goes to the file on GitHub at `--rev`. When a guide mentions a public item by its full name in backticks, such as `mylib.Parser`, the name links to its API card.

GitHub doesn't color Blood code, so many projects mark it as `rust`. `bloodroot` colors those blocks as Blood. Mark real Rust as `rs`.

The README and guides keep their raw HTML, so only pass `--guide` for a project you trust.

`--style` loads your `style.css` after the page's own. Set the colors and fonts there, such as `--red`, `--bg` and `--mono`.

## Example: the Bloody MCP docs

[mcp.blooddocs.dev](https://mcp.blooddocs.dev) is a whole docs site made with `bloodroot`: a home page, eight guides, an About page and an API page for each of 11 packages. Search covers all of them.

![The home page of the Bloody MCP docs, with its guides and packages in the menu on the left](assets/bloodroot-site.png)

This is the command that builds it, from the [Bloody MCP repository](https://github.com/dbettin/bloody-mcp):

```sh
bloodroot . site/dist --title "Bloody MCP" --rev v0.3.1 \
  --repo https://github.com/dbettin/bloody-mcp \
  --style site/style \
  --guide docs/installation.md --guide docs/servers.md \
  --guide docs/clients.md --guide docs/http.md \
  --guide docs/extensions.md --guide docs/testing.md \
  --guide docs/benchmarks.md --guide docs/blood-mcp.md \
  --foot docs/about.md \
  --mcp-url https://mcp.blooddocs.dev/docs/mcp
```

The home page is the project's README. The red and the fonts come from [its `style.css`](https://github.com/dbettin/bloody-mcp/tree/main/site/style).

These docs are made the same way. [`docs/build.sh`](build.sh) builds them from Bloodroot's own repository.
