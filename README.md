## Overview

These dotfiles are for [Neovim](https://neovim.io/). Plugins are
managed with [lazy.nvim](https://github.com/folke/lazy.nvim).

Clone this project and run `activate.sh`:

```bash
git clone git@github.com:braintreeps/vim_dotfiles ~/vim_dotfiles
~/vim_dotfiles/activate.sh
```

`activate.sh`:

- symlinks `~/.vim` and `~/.config/nvim` into this repo. Anything
  already at those paths that is not a symlink is moved to `<path>.bak`.
- installs lazy.nvim and all plugins at the versions pinned in
  `config/nvim/lazy-lock.json`.

It is safe to re-run.

### How the config is laid out

- `config/nvim/init.lua` is the Neovim entry point. It sources the shared
  vimscript config (`vimrc`), then sets up lazy.nvim.
- `config/nvim/lua/plugins/*.lua` hold the plugin specs.
- `config/nvim/lazy-lock.json` pins plugin versions. Commit it after updating
  plugins.

### Managing plugins

- `:Lazy` shows plugin status and lets you install, update or clean plugins.
- `:Lazy restore` puts every plugin back to the version in `lazy-lock.json`.
- `:Lazy update` updates plugins and rewrites `lazy-lock.json`.

To add a plugin, add a spec to a file in `config/nvim/lua/plugins/` and restart
Neovim. lazy.nvim installs missing plugins on startup.

Some plugins have build steps. For example, the `fzf` plugin runs
`./install --bin` to download the `fzf` binary. If a plugin fails to install,
check `:Lazy` and `:checkhealth`.

### Language servers, formatting and linting

- LSP (`config/nvim/lua/plugins/lsp.lua`) uses Neovim's built-in client with
  `nvim-lspconfig`. Servers are enabled only if their binary is on `PATH`:
  `gopls`, `bash-language-server` and `java-language-server`.
- Formatting (conform.nvim) and linting (nvim-lint) are configured in
  `config/nvim/lua/plugins/conform.lua`. Formatters and linters are skipped if
  their binary is not installed. Formatting on save is on for `bzl` and
  `terraform`; for other languages, add an empty `.ale_fix_on_save` file to
  the repo to turn it on.
- Colors: `vibrantink`, set in `vimrc`.

We have included our `tmux.conf` as `tmux_example.conf`.  To use some of the
vimmux :magic:, please link that  to `~/.tmux.conf`:

`ln -s ~/.vim/tmux_example.conf ~/.tmux.conf`

## Default Shortcuts

The file explorer - NERD Tree:

```
\nt - open/close NERD Tree
\nf - reveal the current file in NERD Tree
\nr - refresh the contents of NERD Tree (can also use r or R to refresh a folder)
? - in NERD Tree to see all its shortcuts
```

File search - fzf:

```
\ff - find a file
\fg - find a file that is committed to git
\fb - find an open buffer
\ft - find ctags
```

Comments (watch out for \'s):

```
gc<motion> - toggle comments
gcc - toggle comments on the current line
\cc - toggle comments
\uc - toggle comments
```

Vimux (must be inside a tmux)

```
\vp - prompt for a command to run in vimux
\vs - send the block of code to the vimux window
\vl - run the last vimux command
```

Language server (only in buffers with an attached server)

```
gd - go to definition        gD - go to declaration
gr - references              gi - implementation
K - hover docs               \D - type definition
\rn - rename                 \ca - code action
\ds - document symbols      :Symbols <query> - workspace symbols
\fd - format with the language server
\e - show diagnostics for the line   \q - diagnostics to the location list
[d / ]d - previous / next diagnostic
```

Format, lint and diagnostics

```
\af - format the buffer (conform)
\al - lint the buffer
\an / \aj - next diagnostic       \ap / \ak - previous diagnostic
\xx - diagnostics panel (trouble)  \xb - buffer diagnostics  \xq - quickfix
]h / [h - next / previous git hunk
\ig - toggle indent guides
```

Jump to definition - CTags

```
CTRL+] - jump to definition
g CTRL+] - pop up a selector if there is more than one definition; if there is only one, jump there
\rt - rebuild tags
```

Git

```
\gw - git grep for the word under the cursor
\gh - get the github url for the current file
```

Whitespace

```
\cw - clean up trailing whitespace at the end of the line
```

Ruby Specific Mappings

```
\rb - run all specs in current buffer
\rc - run all specs in current context
\rf - run the spec under the cursor
\rl - run the last spec
\rs - syntax check the current file
Ctrl+L (in insert mode) - insert a " => " at the current cursor position
```

Python-Specific Mappings

```
\rb - run all tests in the current buffer (pytest or nose)
\rf - run the current test
\rl - run the last test
```

Searching

```
\nh - :nohlsearch - stop highlighting the last search
```

CrossPaste

```
\qp - Send current block of text (from blank line before to semicolon after)
      prompting for text substitutions
```
