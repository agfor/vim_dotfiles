return {
  {
    'akhaku/vim-java-unused-imports',
  },
  {
    'aklt/plantuml-syntax',
  },
  {
    'arthurxavierx/vim-caser',
  },
  {
    'airblade/vim-gitgutter',
    branch = 'main',
  },
  {
    'google/vim-maktaba',
  },
  {
    'google/vim-glaive',
    dependencies = {
      'google/vim-maktaba',
    },
  },
  {
    'google/vim-codefmt',
    dependencies = {
      'google/vim-maktaba',
    },
  },
  {
    'benmills/vim-commadown',
  },
  {
    'benmills/vimux',
  },
  {
    'bkad/CamelCaseMotion',
  },
  {
    'cespare/vim-toml',
    branch = 'main',
  },
  {
    'chase/vim-ansible-yaml',
  },
  {
    'dewyze/vim-ruby-block-helpers',
  },
  {
    'derekwyatt/vim-scala',
  },
  {
    'ekalinin/Dockerfile.vim',
  },
  {
    'elixir-lang/vim-elixir',
  },
  {
    'elubow/cql-vim',
  },
  {
    'fatih/vim-go', 
    commit = '8c4db1c61432511a3aa55971dabb2171cbcba7b1',
    build = ':GoInstallBinaries',
  },
  {
    'Glench/Vim-Jinja2-Syntax',
  },
  {
    'godlygeek/tabular',
  },
  {
    'tpope/vim-markdown',
  },
  {
    'google/vim-jsonnet',
  },
  {
    'guns/vim-clojure-highlight',
  },
  {
    'guns/vim-clojure-static',
  },
  {
    'hashivim/vim-terraform',
  },
  {
    'henrik/vim-indexed-search',
  },
  {
    'janko-m/vim-test',
  },
  {
    'jergason/scala.vim',
  },
  {
    'jgdavey/vim-turbux',
    branch = 'main',
  },
  {
    'junegunn/vim-easy-align',
  },
  {
    'jlanzarotta/bufexplorer',
    commit = 'f3bbe12664b08038912faac586f6c0b5104325c3',
    keys = {
      { "<leader>be", "<cmd>BufExplorer<cr>", desc = "Open Buffer Explorer" },
    },
  },
  {
    'jparise/vim-graphql',
    commit = '7ecedede603d16de5cca5ccefbde14d642b0d697',
  },
  {
    'kshenoy/vim-signature',
  },
  {
    'junegunn/fzf',
    build = './install --bin',
  },
  {
    'junegunn/fzf.vim',
  },
  {
    'kana/vim-textobj-user',
  },
  {
    'kchmck/vim-coffee-script',
  },
  {
    'kien/rainbow_parentheses.vim',
  },
  {
    'lmeijvogel/vim-yaml-helper',
  },
  {
    'mattn/emmet-vim',
  },
  {
    'mileszs/ack.vim',
  },
  {
    'nelstrom/vim-textobj-rubyblock',
    dependencies = {
      'kana/vim-textobj-user',
    },
  },
  {
    'pangloss/vim-javascript',
  },
  {
    'mxw/vim-jsx',
  },
  {
    'pgr0ss/vim-github-url',
  },
  {
    'prabirshrestha/async.vim',
  },
  {
    'prabirshrestha/asyncomplete.vim',
    ft = 'java',
  },
  {
    'prabirshrestha/asyncomplete-lsp.vim',
    ft = 'java',
  },
  {
    'prabirshrestha/vim-lsp',
  },
  {
    'rust-lang/rust.vim',
  },
  {
    'scrooloose/nerdtree',
  },
  {
    'tfnico/vim-gradle',
  },
  {
    'tomtom/tcomment_vim',
  },
  {
    'tpope/vim-cucumber',
  },
  {
    'tpope/vim-endwise',
  },
  {
    'tpope/vim-salve',
    ft = 'clojure',
  },
  {
    'tpope/vim-projectionist',
  },
  {
    'tpope/vim-dispatch',
    ft = 'clojure',
  },
  {
    'tpope/vim-fireplace',
    ft = 'clojure',
  },
  {
    'tpope/vim-sexp-mappings-for-regular-people',
    ft = 'clojure',
  },
  {
    'guns/vim-sexp',
    ft = 'clojure',
  },
  {
    'tpope/vim-fugitive',
  },
  {
    'tpope/vim-ragtag',
  },
  {
    'tpope/vim-rake',
  },
  {
    'tpope/vim-rails',
  },
  {
    'tpope/vim-repeat',
  },
  {
    'tpope/vim-rhubarb',
  },
  {
    'tpope/vim-surround',
  },
  {
    'tpope/vim-unimpaired',
  },
  {
    'tpope/vim-vinegar',
  },
  {
    'tpope/vim-abolish',
  },
  {
    'uarun/vim-protobuf',
  },
  {
    'vim-ruby/vim-ruby',
  },
  {
    'vim-scripts/Align',
  },
  {
    'vim-scripts/VimClojure',
  },
  {
    'vim-scripts/groovyindent-unix',
  },
  {
    'vim-scripts/mako.vim',
  },
  {
    'vim-scripts/matchit.zip',
  },
  {
    'rodjek/vim-puppet',
  },
  {
    'tweekmonster/wstrip.vim',
    commit = '02826534e60a492b58f9515f5b8225d86f74fbc8',
  },
  {
    'leafgarland/typescript-vim',
  },
  {
    'AndrewRadev/splitjoin.vim',
  },
  {
    'machakann/vim-swap',
  },
  {
    'wellle/targets.vim',
  },
  {
    'romainl/vim-qf',
  },
  {
    'wellle/tmux-complete.vim',
  },
  {
    'samguyjones/vim-crosspaste',
  },
  {
    'nathanaelkane/vim-indent-guides',
  },
  {
    'github/copilot.vim',
  },
  {
    'w0rp/ale',
  },
  {
    'neovim/nvim-lspconfig',
  },
  {
    'nvim-lua/plenary.nvim' -- Required for telescope,
  },
  {
    'nvim-telescope/telescope.nvim',
    commit = '80cdb00b221f69348afc4fb4b701f51eb8dd3120',
  },
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    -- Newest commit that works with Neovim 0.11 and tree-sitter-cli 0.25.x.
    -- Later commits require tree-sitter-cli 0.26.1+ (and eventually Neovim 0.12+).
    commit = "f8bbc3177d929dc86e272c41cc15219f0a7aa1ac",
    lazy = false, -- main does not support lazy-loading
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install({
        "bash", "c_sharp", "clojure", "comment", "css", "go", "graphql", "html",
        "java", "javascript", "json", "kotlin", "lua", "markdown", "php", "python",
        "regex", "ruby", "rust", "scala", "toml", "typescript",
      })
      -- main doesn't enable highlighting/indent itself: turn them on for any
      -- buffer whose filetype has a parser installed.
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          if pcall(vim.treesitter.start, args.buf) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
