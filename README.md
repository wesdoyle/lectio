#  lectio

A muted colorscheme with light and dark modes, inspired by a photo taken during an evening walk.

Originally designed for nvim, with ports for [Ghostty, Zellij, VS Code, and JetBrains
IDEs](extras/README.md).

<img src="lectio.png" width="260" alt="the sun setting behind clouds"> <img src="lectio-editor.png" width="584" alt="nvim using lectio colorscheme"> <img src="lectio-editor-light.png" width="584" alt="nvim using lectio colorscheme">




## Palette

| Name | Dark | Light | Uses |
|---|---|---|---|
| ground | <img src="assets/swatches/dark-bg0.svg" width="14"> `#1d221c` | <img src="assets/swatches/light-bg0.svg" width="14"> `#f6f1e7` | Normal background |
| woods | <img src="assets/swatches/dark-bg1.svg" width="14"> `#252b24` | <img src="assets/swatches/light-bg1.svg" width="14"> `#eee8db` | CursorLine, StatusLine, panels |
| woods +1 | <img src="assets/swatches/dark-bg2.svg" width="14"> `#2e352c` | <img src="assets/swatches/light-bg2.svg" width="14"> `#e5dfd0` | Pmenu, floating windows |
| woods +2 | <img src="assets/swatches/dark-bg3.svg" width="14"> `#3a4437` | <img src="assets/swatches/light-bg3.svg" width="14"> `#d8d1bf` | borders, folds, separators |
| text | <img src="assets/swatches/dark-fg0.svg" width="14"> `#d7d3c6` | <img src="assets/swatches/light-fg0.svg" width="14"> `#3c443a` | main text, variables, identifiers, properties |
| text, dimmed | <img src="assets/swatches/dark-fg1.svg" width="14"> `#b1ae9f` | <img src="assets/swatches/light-fg1.svg" width="14"> `#5c6457` | operators, punctuation, delimiters |
| distance | <img src="assets/swatches/dark-comment.svg" width="14"> `#79836f` | <img src="assets/swatches/light-comment.svg" width="14"> `#6f7666` | comments, hints, doc strings |
| twilight | <img src="assets/swatches/dark-fg2.svg" width="14"> `#5d6556` | <img src="assets/swatches/light-fg2.svg" width="14"> `#a3a08e` | line numbers, whitespace, backdrops, inlay hints |
| sun | <img src="assets/swatches/dark-sun.svg" width="14"> `#dfa257` | <img src="assets/swatches/light-sun.svg" width="14"> `#a06316` | functions, headings, titles, search, warnings |
| afterglow | <img src="assets/swatches/dark-afterglow.svg" width="14"> `#d69a78` | <img src="assets/swatches/light-afterglow.svg" width="14"> `#a5522f` | constants, numbers, booleans, builtins, escapes |
| sky | <img src="assets/swatches/dark-sky.svg" width="14"> `#8fb4c9` | <img src="assets/swatches/light-sky.svg" width="14"> `#3a6c8c` | types, structs, links, info diagnostics, git change |
| cloud | <img src="assets/swatches/dark-cloud.svg" width="14"> `#8497ab` | <img src="assets/swatches/light-cloud.svg" width="14"> `#57697e` | keywords, statements, imports, visual selection |
| field | <img src="assets/swatches/dark-field.svg" width="14"> `#94a878` | <img src="assets/swatches/light-field.svg" width="14"> `#54703c` | strings, characters, git add, success states |
| ember | <img src="assets/swatches/dark-ember.svg" width="14"> `#cf7060` | <img src="assets/swatches/light-ember.svg" width="14"> `#b04b3c` | errors, deletions, debug, spell |


## Install

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "wesdoyle/lectio",
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("lectio")
  end,
}
```

With [vim-plug](https://github.com/junegunn/vim-plug):

```vim
Plug 'wesdoyle/lectio'
colorscheme lectio
```

Or with no plugin manager at all:

```sh
git clone https://github.com/wesdoyle/lectio \
  ~/.local/share/nvim/site/pack/themes/start/lectio
```

## Usage

```vim
:colorscheme lectio
```

`lectio` has a single light/dark mode and follows your `'background'` setting.

## Options

```lua
require("lectio").setup({
  transparent = false, -- omit the Normal background
  italics = true,      -- italic comments
  overrides = nil,     -- function(palette) -> table of highlight groups
})
vim.cmd.colorscheme("lectio")
```

Example override:

```lua
overrides = function(p)
  return {
    CursorLine = { bg = p.bg2 },
    ["@keyword"] = { fg = p.cloud, italic = true },
  }
end
```
## Other tools

The same palette is generated for a handful of other tools and lives in
[`extras/`](extras/README.md).

| Tool | Install |
|---|---|
| [Zellij](extras/README.md#zellij) | `cp extras/zellij/lectio.kdl ~/.config/zellij/themes/` |
| [Ghostty](extras/README.md#ghostty) | `cp extras/ghostty/lectio-* ~/.config/ghostty/themes/` |
| [VS Code](extras/README.md#vs-code) | `cp -r extras/vscode/lectio ~/.vscode/extensions/lectio-theme` |
| [JetBrains](extras/README.md#jetbrains-ides) | `./scripts/build-jetbrains-plugin.sh`, then install the zip from disk |

Each still needs a line of config to select the theme — see
[extras/README.md](extras/README.md).

## Development

```sh
nvim -l scripts/contrast.lua
nvim --headless -l scripts/smoke.lua
./test/preview.sh
./test/preview.sh light
```
