<h1 align="center">Vials Docs</h1>

<p align="center">
  API docs for any <a href="https://github.com/anomalyco/blood">Blood</a> project, the way <code>cargo doc</code> does it for Rust.
</p>

<p align="center">
  <a href="https://vials.blooddocs.dev/docs/"><b>Guide</b></a> ·
  <a href="https://vials.blooddocs.dev"><b>Blood Vials</b></a> ·
  <a href="https://mcp.blooddocs.dev"><b>Example site</b></a> ·
  <a href="#install"><b>Install</b></a>
</p>

<p align="center">
  <a href="https://lab.blooddocs.dev/#z=lZJBi9tADIXv_hWPOcVgJvfAUkrpYQ9LD-2tlKzWI8citmRmZJIS8t-L3SVJT23nMIc30uPT6G23-NYzXigfk50UPY82cRLCKYtzQWcZhInaIx0YJ_EepozieW4dpAniBSN7bylW2y2-KAjJ2oIizg1eb5ZxogO_wuesBeIQdUNLOZXfvqQQTXyO1TS_oVOMJLqpocyp4ILiKZafJX71JIYrOpLhUX-2zzlbxhWXCgAGdugC-3QfK6rt-UzjNPCmvlWJ81jwhO-rspx7w7PziAuURt4hlJ4mLvGT5Hbg0OAomhZ5_Y7QoJPhoextMEuhwZyHHUJo4Hz2HcJHtKsBKNusCd4zLMtBNIYG73y7FT62gylvalyb_4OLlJnuhJ3-M90SiKUZokUSQ_yvVD_W-48FxTVAe5t9c-elA6vvx_e0PTzcpHUVDUKo6_pDda1-AQ&n=vials-docs&deps=vials-docs&run" title="Run vials-docs on a small package in the Blood Lab"><img alt="Lab results" src="https://blooddocs.dev/assets/lab-badge.svg"></a>
</p>

Point `vials-docs` at a project and it writes a page for each package. Every public type and function gets its signature, its `///` comment, its example and a link to its source. The pages come as HTML and Markdown, with search.

[Blood Vials](https://vials.blooddocs.dev), the Blood package browser, uses Vials Docs for the API reference on its package pages. Open [`bloody`](https://vials.blooddocs.dev/gh/dbettin/bloody-mcp/pkg/bloody.html) there and scroll past its README to see one.

<p align="center">
  <a href="https://mcp.blooddocs.dev"><img src="docs/assets/vials-docs-site.png" width="820" alt="The Bloody MCP docs, made with Vials Docs, with guides and packages in the menu on the left"></a>
</p>

## Install

You need Blood 0.0.30, Clang 16 or later, and Git. Clone this repository and build the command:

```sh
git clone https://github.com/dbettin/blood-root && cd blood-root
blood pkg fetch && blood build vials_docs.cli.main -o vials-docs
```

`blood pkg add` can't install it, because Blood doesn't let a package you add open files or run programs on its own. Copy the `vials-docs` file anywhere on your `PATH`.

## Use

Run it in your project's folder. If the project has dependencies, run `blood pkg fetch` there first.

```sh
cd ../mylib
vials-docs
```

Open `docs/api/index.html`. To make a whole docs site, add your guides and your own style:

```sh
vials-docs . site --guide docs/start.md --guide docs/errors.md --style site-style
```

The [guide](https://vials.blooddocs.dev/docs/) covers every flag, and `vials-docs --help` lists them.

## Badge

Every page ends with a small badge that links back here. `--no-badge` leaves it out.

<a href="https://vials.blooddocs.dev/docs/"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/assets/made-with-vials-docs-dark.svg"><img src="docs/assets/made-with-vials-docs.svg" height="32" alt="Made with Vials"></picture></a>

To show it in a README, paste this. Its words are white on GitHub's dark theme and black on the light one:

```html
<a href="https://vials.blooddocs.dev/docs/"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/dbettin/blood-root/main/docs/assets/made-with-vials-docs-dark.svg"><img src="https://raw.githubusercontent.com/dbettin/blood-root/main/docs/assets/made-with-vials-docs.svg" height="32" alt="Made with Vials"></picture></a>
```

## Serve the docs to an agent

Every set of pages comes with an MCP server that lets an agent search the docs, look up an item and read a page. Each site gets an MCP page, linked from its footer, that says how to connect.

`vials-docs mcp` runs the server over stdio on the reader's machine:

```sh
claude mcp add mylib-docs -- vials-docs mcp /path/to/mylib/docs/api
```

`vials-docs serve` serves a site with its server at `/docs/mcp`. Pass that address to `--mcp-url` and the MCP page shows it with a command for each client:

```sh
vials-docs . site --mcp-url https://docs.example.com/docs/mcp
vials-docs serve site --host docs.example.com
```

## Use it from Blood

These packages can be added to your own project:

| Package | What it does |
|---|---|
| `vials_docs` | Lays out a reference page. It needs no capabilities |
| `vials_docs.text` | Turns Markdown into HTML and highlights Blood code. It needs no capabilities |
| `vials_docs.gen` | Reads a project and writes its pages |
| `vials_docs.mcp` | Tools that search and read the pages, for a [Bloody MCP](https://github.com/dbettin/bloody-mcp) server |

```sh
blood pkg add github:dbettin/blood-root --branch=main --path=pkg/vials_docs --name=vials_docs
```

## License

[MIT](LICENSE). The OpenMono fonts inside the pages are under the [SIL Open Font License](OFL.txt).

Made by [Dave Bettin](https://github.com/dbettin). A community project, not affiliated with the Blood language project.
