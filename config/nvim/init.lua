vim.cmd.source(vim.fn.stdpath("config") .. "/vimrc.vim")
-- Built-in replacement for vim-scripts/matchit.zip
vim.cmd.packadd("matchit")
require("config.lazy")
