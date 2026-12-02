#!/bin/bash

set -euo pipefail

dotfiles_dir=$(cd "$(dirname "$0")"; pwd)

# link <target in dotfiles> <link path>
# Does nothing if <link path> already resolves to <target> (e.g. when this repo
# was cloned directly into ~/.vim). Otherwise replaces an existing symlink, or
# moves an existing file or directory aside to <link path>.bak.
link() {
  local target="$1" link_path="$2"

  if [ -e "$link_path" ] && [ "$(readlink -f "$link_path")" = "$(readlink -f "$target")" ]; then
    return
  fi

  if [ -L "$link_path" ]; then
    rm "$link_path"
  elif [ -e "$link_path" ]; then
    echo "Moving existing ${link_path} to ${link_path}.bak"
    mv "$link_path" "${link_path}.bak"
  fi

  ln -s "$target" "$link_path"
}

# ~/.vim and ~/.vimrc hold the shared vimscript config (and runtime files),
# which the Neovim config sources.
link "${dotfiles_dir}/vim" "${HOME}/.vim"
link "${dotfiles_dir}/vimrc" "${HOME}/.vimrc"

# Neovim reads its config from ~/.config/nvim.
mkdir -p "${HOME}/.config"
link "${dotfiles_dir}/config/nvim" "${HOME}/.config/nvim"

# Bootstrap lazy.nvim and install plugins at the versions pinned in
# config/nvim/lazy-lock.json.
nvim --headless "+Lazy! restore" +qa
