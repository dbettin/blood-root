<h1 align="center">hemopedia</h1>

<p align="center">
  API docs for any <a href="https://github.com/anomalyco/blood">Blood</a> project, the way <code>cargo doc</code> does it for Rust.
</p>

<p align="center">
  <a href="https://hemopedia.blooddocs.dev"><b>Guide</b></a> ·
  <a href="https://mcp.blooddocs.dev"><b>Example site</b></a> ·
  <a href="#install"><b>Install</b></a>
</p>

Point `hemopedia` at a project and it writes a page for each package. Every public type and function gets its signature, its `///` comment, its example and a link to its source. The pages come as HTML and Markdown, with search.

<p align="center">
  <a href="https://mcp.blooddocs.dev"><img src="docs/assets/hemopedia-site.png" width="820" alt="The Bloody MCP docs, made with hemopedia, with guides and packages in the menu on the left"></a>
</p>

## Install

You need Blood 0.0.28, Clang 16 or later, and Git. Clone this repository and build the command:

```sh
git clone https://github.com/dbettin/hemopedia && cd hemopedia
blood pkg fetch && blood build hemopedia_cli.main -o hemopedia
```

`blood pkg add` can't install it, because Blood doesn't let a package you add open files or run programs on its own. Copy the `hemopedia` file anywhere on your `PATH`.

## Use

Run it in your project's folder. If the project has dependencies, run `blood pkg fetch` there first.

```sh
cd ../mylib
hemopedia
```

Open `docs/api/index.html`. To make a whole docs site, add your guides and your own style:

```sh
hemopedia . site --guide docs/start.md --guide docs/errors.md --style site-style
```

The [guide](https://hemopedia.blooddocs.dev) covers every flag, and `hemopedia --help` lists them.

## Badge

Every page ends with a small badge that links back here. `--no-badge` leaves it out.

<a href="https://hemopedia.blooddocs.dev"><img src="docs/assets/made-with-hemopedia.svg" height="32" alt="Made with hemopedia"></a>

To show it in a README or on another site, paste this. It follows the reader's light or dark theme:

```html
<a href="https://hemopedia.blooddocs.dev"><img src="https://raw.githubusercontent.com/dbettin/hemopedia/main/docs/assets/made-with-hemopedia.svg" height="32" alt="Made with hemopedia"></a>
```

## Serve the docs to an agent

`hemopedia mcp` is an MCP server over stdio. It lets an agent search the pages, look up an item and read a package:

```sh
claude mcp add mylib-api -- hemopedia mcp /path/to/mylib/docs/api
```

## Use it from Blood

These packages can be added to your own project:

| Package | What it does |
|---|---|
| `hemopedia` | Lays out a reference page. It needs no capabilities |
| `hemopedia.text` | Turns Markdown into HTML and highlights Blood code. It needs no capabilities |
| `hemopedia.gen` | Reads a project and writes its pages |
| `hemopedia.mcp` | Tools that search and read the pages, for a [Bloody MCP](https://github.com/dbettin/bloody-mcp) server |

```sh
blood pkg add github:dbettin/hemopedia --branch=main --path=pkg/hemopedia --name=hemopedia
```

## License

[MIT](LICENSE). The OpenMono fonts inside the pages are under the [SIL Open Font License](OFL.txt).

Made by [Dave Bettin](https://github.com/dbettin). A community project, not affiliated with the Blood language project.
