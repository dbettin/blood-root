# Examples

Examples live in a Blood file that builds and runs, so `blood check` catches a broken one. Each is a function whose doc comment is the name of the item it's for. The code above it, back to the example before it, is the example's too, for the types and impls it needs:

```blood show
namespace examples.csv

/// Runs every example in order: `blood run examples.csv.main`.
pub fn main() needs { std.sys.Stdio } fails { std.sys.IoError, csv.Error } {
    ex_count_rows()?
}

/// csv.count_rows
fn ex_count_rows() needs { std.sys.Stdio } fails { std.sys.IoError, csv.Error } {
    let n = csv.count_rows("a\nb\n", csv.Options.rfc4180())?
    std.sys.Stdio.write_out("$n rows\n")?
}
```

`bloodroot.examples(source, dep)` reads them by item name; put each on its `Item`. On the page the function becomes the program's `main`, with the same `needs` and `fails`.

| Button | What it does |
|---|---|
| `main` | Shows the whole program. |
| Copy | Copies the program. |
| Run | POSTs the program to `build`. |

If the server returns a `wasm32-wasip1` module, the page runs it in a worker, with stdout and exit only, for at most 5 seconds. The docs site's server is [`apps/server`](https://github.com/dbettin/blood-docs/tree/main/apps/server) in blood-docs.

An example with a `dep` sends that package's name in an `X-Blood-Deps` header. The whole program starts with a comment holding the command that adds the package. That command is `add` when it's set, or `blood pkg add DEP` for Blood's own packages.

The docs site's server compiles Blood's own packages and the community packages the package index lists in its `api/play.json`.
