# Plugin for ZSH who display Nodejs info

Plugin creates a global variable with NodeJS information that can be displayed in prompts.

### Example

```sh
PROMPT='$pr_node ...REST OF PROMPT'
```

## Settings

Set these before the prompt is drawn; they are read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_NODE_SYMBOL` | `󰎙` | Symbol before the Node.js version |
| `PR_NODE_MIN_WIDTH` | `100` | Hide the segment below this many columns |

## Installation

### This plugin depends on [zsh-helpres](https://github.com/zpm-zsh/helpers) and [zsh-colors](https://github.com/zpm-zsh/colors)

If you don't use [zpm](https://github.com/zpm-zsh/zpm), install it manually and activate it before this plugin. 
If you use zpm you don’t need to do anything

### If you use [oh-my-zsh](https://github.com/robbyrussell/oh-my-zsh)

* Clone this repository into `~/.oh-my-zsh/custom/plugins`
```sh
cd ~/.oh-my-zsh/custom/plugins
git clone https://github.com/zpm-zsh/pr-node
```
* After that, add `pr-node` to your oh-my-zsh plugins array.

### If you use [Zgen](https://github.com/tarjoilija/zgen)

1. Add `zgen load zpm-zsh/pr-node` to your `.zshrc` with your other plugin
2. run `zgen save`

### If you use my [ZPM](https://github.com/zpm-zsh/zpm)

* Add `zpm load zpm-zsh/pr-node` into your `.zshrc`