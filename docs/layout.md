# Use the layout on your own pages

```sh
blood pkg add github:dbettin/hemopedia --branch=main --path=pkg/hemopedia --name=hemopedia
```

It needs no capabilities. Its dependency `hemopedia.text` comes from the same repository.

It works in two steps, so the Markdown stays readable for agents and `blood`-style tools, and the HTML gets the layout.

1. `hemopedia.markdown(items, file_url)` writes a page's items as Markdown: a section per kind, each type followed by its methods, then a table of files. An `Item` is what `blood --json map --sig --docs` and `blood show` tell you about a definition, plus its example.
2. Render that Markdown with your own renderer, then pass the HTML to `hemopedia.page(html, options)`. It adds an index of every item with its first sentence and a filter, and turns each item into a card. Every id the Markdown gave an item stays, so links into the page keep working.

```blood show
let md = hemopedia.markdown(items, "https://github.com/me/thing/blob/v1.0.0/")
let html = hemopedia.page(render(md), hemopedia.Options {
    prefixes: ["thing."],   // the index shows `Parser` for `thing.Parser`
    build: "/api/build",    // where Run sends a program; "" leaves Run off
    assets: "/assets/",     // where hemopedia.css and hemopedia.js are served
})
```

Serve `hemopedia.CSS` as `hemopedia.css` and `hemopedia.JS` as `hemopedia.js` from `assets`. The stylesheet reads your site's colors and fonts when it has them (`--panel`, `--ink`, `--mono`, `--sans` and the like) and falls back to dark ones. Set `data-theme="light"` on `<html>` for the light set.
