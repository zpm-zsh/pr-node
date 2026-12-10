#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin helpers

local root="$(mktemp -d)"
trap 'command rm -rf "$root"' EXIT
mkdir -p "$root/bin" "$root/proj"
print -r -- $'#!/bin/sh\necho v1.2.3' >| "$root/bin/node"
chmod +x "$root/bin/node"
print '{}' >| "$root/proj/package.json"

path=( "$root/bin" $path )
hash -r
cd "$root/proj"
load_plugin pr-node

COLUMNS=120
run_hooks
assert_match '1\.2\.3' "$(plain "$pr_node")" 'version shown in a directory with package.json'

PR_NODE_SYMBOL='%'
run_hooks
assert_match '%' "$(plain "$pr_node")" 'a literal % in the symbol is shown'
assert_eq 0 "$(plain "$pr_node" | grep -c '%{')" 'a literal % does not open a prompt escape'
PR_NODE_SYMBOL=X

PR_NODE_MIN_WIDTH=200
run_hooks
assert_eq '' "$pr_node" 'PR_NODE_MIN_WIDTH set after load hides the segment below it'

PR_NODE_MIN_WIDTH=100
COLUMNS=99
run_hooks
assert_eq '' "$pr_node" 'hidden below the default width of 100'

harness_finish
