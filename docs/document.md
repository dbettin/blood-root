# Document a project

Build the command once from [its repository](https://github.com/dbettin/blood-root), then run it on your project:

```sh
git clone https://github.com/dbettin/blood-root && cd blood-root
blood pkg fetch && blood build vials_docs.cli.main -o vials-docs
./vials-docs ../mylib
```

It needs your project's dependencies fetched (`blood pkg fetch` in it) and writes `../mylib/docs/api/`. Open `index.html` there. It refuses to write into a folder that has files it didn't write.

| Flag | What it does |
|---|---|
| `OUT` | Where the pages go, after the project's folder. The default is `PROJECT/docs/api` |
| `--repo URL` | The project on GitHub, for source links and the install command. The default is the git remote `origin` when it is on GitHub |
| `--rev REV` | The tag or commit those links pin. The default is the checked-out commit |
| `--guide FILE` | A Markdown file in the project that becomes a page. Repeat it for each guide |
| `--foot FILE` | A page like a guide's, linked from every page's footer instead of the menu, such as an About page. Repeat it for each one |
| `--source FILE` | A file in the project that every page's View source lists after the page's own files, such as the script that builds the site. Repeat it for more |
| `--style DIR` | A folder with a `style.css` for the pages, and the fonts and images it uses |
| `--examples DIR` | A folder of examples in the project. The default is `examples/api` |
| `--build URL` | Where an example's Run button sends it to compile, such as a docs site's `/api/build`. Without it there's no Run button |
| `--mcp-url URL` | The docs' hosted MCP endpoint, such as `https://docs.example.com/docs/mcp`, for the [MCP page](agents.md). Without it the page shows only the server on the reader's machine |
| `--no-badge` | Leave the Made with Vials badge out of the footer |
| `--no-issues` | Leave the footer's Report an issue link out. With `--repo` or a GitHub `origin`, every page has one that opens a new issue on that repository, with the page's address filled in |
| `--markdown` | Write the Markdown, `index.json` and `llms.txt`, but no HTML |

Each package's page starts with what the doc comment above `Package {` in its `package.blood` says, and the command that adds it. The overview has a table of the packages and the README. Folders named `examples`, `tests` or `bench` aren't searched for packages.

Every set of pages also gets an MCP page that tells readers how to connect an agent to the docs. [Serve the docs to an agent](agents.md) covers it.

## On Blood Vials

[Blood Vials](https://vials.blooddocs.dev), the Blood package browser, runs Vials Docs on Blood's own packages and on a list of community repositories. The reference goes under each package's README. To add your repository to the list, follow [Document your package](https://vials.blooddocs.dev/document.html) on Vials.
