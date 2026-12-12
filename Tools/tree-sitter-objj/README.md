# tree-sitter-objj (vendored)

Copy of [tree-sitter-objj](https://github.com/enquora-net/tree-sitter-objj)
by David Richardson (MIT, see `LICENSE.txt`), the Objective-J grammar used by
the Zed extension in `Tools/zed-objective-j`. The upstream revision is
recorded in `UPSTREAM_REVISION`.

Upstream does not commit its generated parser, but Zed compiles
`src/parser.c` and `src/scanner.c` directly from the repository named in
`extension.toml`. This directory therefore holds the upstream `grammar.js`
and `src/scanner.c` together with the generated `src/`.

Do not edit `grammar.js` or `src/` here: change the grammar upstream.

## Updating

    Tools/tree-sitter-objj/update.sh <tag or commit>

The script copies the grammar at that revision and regenerates `src/`. Then
commit, set `rev` in `Tools/zed-objective-j/extension.toml` to that commit,
and rebuild the dev extension in Zed.
