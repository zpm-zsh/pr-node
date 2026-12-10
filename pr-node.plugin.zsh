#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_NODE_SYMBOL:='󰎙'}
: ${PR_NODE_MIN_WIDTH:=100}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
  zpm load zpm-zsh/helpers
fi

typeset -g pr_node=''
typeset -g _pr_node_key=''
typeset -g _pr_node_version=''

function _pr_node() {
  pr_node=''

  # Skip rendering in narrow terminals; guard against unset $COLUMNS.
  if (( ${COLUMNS:-0} < PR_NODE_MIN_WIDTH )); then
    return 0
  fi

  (( $+commands[node] )) || return 0
  is-recursive-exist package.json || return 0

  # The version is looked up again only when the directory or the node binary changes.
  local key="$PWD|${commands[node]}"
  if [[ $key != "$_pr_node_key" ]]; then
    local nodev
    nodev=$(command node -v)
    _pr_node_version=${nodev#v}
    _pr_node_key=$key
  fi

  pr_node=" %{${c[green]}${c[bold]}%}${PR_NODE_SYMBOL//\%/%%}%{${c[reset]}%} %{${c[green]}${c[bold]}%}$_pr_node_version%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook chpwd _pr_node
add-zsh-hook precmd _pr_node
_pr_node
