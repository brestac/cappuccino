#!/bin/sh
# Vendors tree-sitter-objj at an upstream revision and regenerates src/.
#
# Usage: Tools/tree-sitter-objj/update.sh <tag or commit>
#
# Upstream does not commit its generated parser, which Zed needs, so the
# grammar is copied here and src/parser.c is generated and committed.
# Set TREE_SITTER to use a tree-sitter CLI other than the npm one.

set -e

REVISION=${1:?usage: update.sh <tag or commit>}
UPSTREAM=https://github.com/enquora-net/tree-sitter-objj
DIR=$(cd "$(dirname "$0")" && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

git clone -q "$UPSTREAM" "$TMP/upstream"
git -C "$TMP/upstream" checkout -q "$REVISION"

cp "$TMP/upstream/grammar.js" "$TMP/upstream/LICENSE.txt" "$TMP/upstream/tree-sitter.json" "$DIR/"
cp "$TMP/upstream/src/scanner.c" "$DIR/src/"
git -C "$TMP/upstream" rev-parse HEAD > "$DIR/UPSTREAM_REVISION"

cd "$DIR"
npm install --no-audit --no-fund
${TREE_SITTER:-npx tree-sitter} generate

echo "Vendored $UPSTREAM at $(cat UPSTREAM_REVISION)"
