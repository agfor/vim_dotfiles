return {
  {
    'aklt/plantuml-syntax',
  },
  {
    'arthurxavierx/vim-caser',
  },
  {
    'benmills/vim-commadown',
  },
  {
    'benmills/vimux',
    lazy = false, -- vim-test and turbux call its functions directly
    init = function()
      vim.g.VimuxUseNearestPane = 1
    end,
    keys = {
      { '<LocalLeader>vl', ':wa<CR>:VimuxRunLastCommand<CR>', silent = true, desc = 'Vimux: run last command' },
      { '<LocalLeader>vi', ':wa<CR>:VimuxInspectRunner<CR>', silent = true, desc = 'Vimux: inspect runner' },
      { '<LocalLeader>vk', ':wa<CR>:VimuxInterruptRunner<CR>', silent = true, desc = 'Vimux: interrupt runner' },
      { '<LocalLeader>vx', ':wa<CR>:VimuxClosePanes<CR>', silent = true, desc = 'Vimux: close panes' },
      { '<LocalLeader>vp', ':VimuxPromptCommand<CR>', silent = true, desc = 'Vimux: prompt for command' },
      { '<LocalLeader>vs', '"vy:call VimuxRunCommand(@v)<CR>', mode = 'x', silent = true, desc = 'Vimux: run selection' },
      { '<LocalLeader>vs', 'vip<LocalLeader>vs<CR>', remap = true, silent = true, desc = 'Vimux: run paragraph' },
      {
        '<LocalLeader>ds',
        [==[:call VimuxRunCommand('clear; grep -E "^ *describe[ \(]\|^ *context[ \(]\|^ *it[ \(]\|^ *specify[ \(]\|^ *example[ \(]" ' . bufname("%"))<CR>]==],
        silent = true,
        desc = 'Vimux: list spec structure',
      },
    },
  },
  {
    'bkad/CamelCaseMotion',
  },
  {
    'dewyze/vim-ruby-block-helpers',
    ft = 'ruby',
  },
  {
    'elubow/cql-vim',
  },
  {
    'fatih/vim-go',
    build = ':GoInstallBinaries',
    ft = { 'go', 'gomod' },
    init = function()
      vim.g.go_fmt_command = 'goimports'
      vim.g.go_highlight_trailing_whitespace_error = 0
    end,
  },
  {
    'Glench/Vim-Jinja2-Syntax',
  },
  {
    'guns/vim-clojure-highlight',
  },
  {
    'guns/vim-clojure-static',
  },
  {
    'vim-test/vim-test',
    cmd = { 'TestNearest', 'TestFile', 'TestSuite', 'TestLast', 'TestVisit' },
    dependencies = { 'benmills/vimux' },
    init = function()
      vim.g['test#strategy'] = 'vimux'
      local runners = {}
      vim.g['test#python#runner'] = 'pytest'
      vim.fn.system('grep -q "nose" requirements.txt')
      if vim.v.shell_error == 0 then
        vim.g['test#python#runner'] = 'nose'
      end

      if vim.fn.filereadable('WORKSPACE') == 1 then
        runners.java = { 'bazeltest' }
        vim.g['test#java#runner'] = 'bazeltest'
        vim.g['test#java#bazeltest#test_executable'] = './bazel test'
        vim.g['test#java#bazeltest#file_pattern'] = [[.*/test/.*\.java$]]
      elseif vim.fn.filereadable('settings.gradle') == 1 or vim.fn.executable('./gradlew') == 1 then
        vim.g['test#java#runner'] = 'gradletest'
        local gradle = vim.fn.executable('./gradlew') == 1 and './gradlew' or 'gradle'
        local makeprg = {
          ['*.java'] = gradle .. ' compileTestJava',
          ['*.scala'] = gradle .. ' compileTestScala',
          ['*.gradle'] = gradle .. ' assemble',
        }
        for pattern, prg in pairs(makeprg) do
          vim.api.nvim_create_autocmd('BufEnter', {
            pattern = pattern,
            callback = function() vim.opt_local.makeprg = prg end,
          })
        end
      end
      vim.g['test#custom_runners'] = next(runners) and runners or vim.empty_dict()
    end,
  },
  {
    'jgdavey/vim-turbux',
    branch = 'main',
    ft = 'ruby',
    dependencies = { 'benmills/vimux' },
  },
  {
    'junegunn/vim-easy-align',
    cmd = { 'EasyAlign', 'LiveEasyAlign' },
    keys = { { 'ga', '<Plug>(EasyAlign)', mode = { 'n', 'x' }, desc = 'EasyAlign' } },
    init = function()
      -- Align GHE-flavored markdown tables: <Tab> in visual mode, | in normal mode.
      vim.api.nvim_create_autocmd('FileType', {
        pattern = 'markdown',
        callback = function(args)
          vim.keymap.set('x', '<Tab>', ':EasyAlign*<Bar><CR>', { buffer = args.buf })
          vim.keymap.set('n', '<Bar>', 'vip:EasyAlign*<Bar><CR>', { buffer = args.buf })
        end,
      })
    end,
  },
  {
    'jlanzarotta/bufexplorer',
    keys = {
      { "<leader>be", "<cmd>BufExplorer<cr>", desc = "Open Buffer Explorer" },
    },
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
    dependencies = { 'junegunn/fzf' },
    -- SmartFuzzy is defined in init below. It must not be listed here: lazy.nvim
    -- deletes its command stubs when the plugin loads.
    cmd = { 'Files', 'GFiles', 'Buffers', 'Tags', 'Maps' },
    init = function()
      vim.env.FZF_DEFAULT_COMMAND = [[find . -name "*" -type f 2>/dev/null | grep -v -E "tmp\/|.gitmodules|.git\/|deps\/|_build\/|node_modules\/|vendor\/" | sed "s|^\./||"]]
      vim.env.FZF_DEFAULT_OPTS = '--reverse -i'
      vim.g.fzf_tags_command = [[ctags -R --exclude=".git\|.svn\|log\|tmp\|db\|pkg" --extra=+f --langmap=Lisp:+.clj]]
      vim.g.fzf_action = {
        ['ctrl-t'] = 'tab split',
        ['ctrl-x'] = 'split',
        ['ctrl-s'] = 'split',
        ['ctrl-v'] = 'vsplit',
      }
      -- Tracked files when inside a git repo, otherwise everything.
      vim.api.nvim_create_user_command('SmartFuzzy', function()
        vim.fn.system('git rev-parse --show-toplevel')
        if vim.v.shell_error ~= 0 then
          vim.cmd('Files')
        else
          vim.cmd([[GFiles -co --exclude-standard -- . ':!:vendor/*' ':!:*.rbi']])
        end
      end, {})
    end,
    keys = {
      { '<leader>ff', '<cmd>SmartFuzzy<CR>', silent = true, desc = 'Find files (git-aware)' },
      { '<leader>fg', '<cmd>GFiles<CR>', silent = true, desc = 'Find git files' },
      { '<leader>fb', '<cmd>Buffers<CR>', silent = true, desc = 'Find buffers' },
      { '<leader>ft', '<cmd>Tags<CR>', silent = true, desc = 'Find tags' },
      { '<leader>fm', '<cmd>Maps<CR>', silent = true, desc = 'Find mappings' },
      { '<C-p>', '<cmd>Files<CR>', silent = true, desc = 'Find files' },
    },
  },
  {
    'kana/vim-textobj-user',
  },
  {
    'kchmck/vim-coffee-script',
    init = function()
      vim.g.coffee_no_trailing_space_error = 1
    end,
  },
  {
    'lmeijvogel/vim-yaml-helper',
    init = function()
      vim.g['vim_yaml_helper#auto_display_path'] = 1
    end,
  },
  {
    'mattn/emmet-vim',
  },
  {
    'mileszs/ack.vim',
    cmd = { 'Ack', 'AckAdd', 'AckFromSearch', 'LAck', 'LAckAdd', 'AckFile', 'AckHelp', 'LAckHelp', 'AckWindow', 'LAckWindow' },
    init = function()
      if vim.fn.executable('rg') == 1 then
        -- ack.vim ignores ack_default_options once ackprg is set, so put the
        -- options in ackprg itself.
        vim.g.ackprg = [[rg --vimgrep --type-add 'ruby:*.feature' -g '!tmp' 2>/dev/null]]
      else
        vim.g.ack_default_options = ' --type-add ruby=.feature --ignore-dir=tmp 2>/dev/null'
      end
    end,
    keys = {
      { '<LocalLeader>aw', [[:Ack '<C-R><C-W>']], desc = 'Ack word under cursor' },
    },
  },
  {
    'nelstrom/vim-textobj-rubyblock',
    ft = 'ruby',
    dependencies = {
      'kana/vim-textobj-user',
    },
  },
  {
    'pgr0ss/vim-github-url',
    cmd = 'GitHubURL',
    keys = { { '<LocalLeader>gh', '<cmd>GitHubURL<CR>', silent = true, desc = 'GitHub URL for file' } },
  },
  {
    'rust-lang/rust.vim',
    ft = 'rust',
  },
  {
    'preservim/nerdtree',
    cmd = { 'NERDTree', 'NERDTreeToggle', 'NERDTreeFind', 'NERDTreeFocus', 'NERDTreeMirror' },
    init = function()
      vim.g.NERDTreeIgnore = { '\\.pyc$', '\\.o$', '\\.class$', '\\.lo$', 'tmp' }
      vim.g.NERDTreeHijackNetrw = 0
    end,
    keys = {
      { '<LocalLeader>nt', '<cmd>NERDTreeToggle<CR>', silent = true, desc = 'NERDTree toggle' },
      { '<LocalLeader>nr', '<cmd>NERDTree<CR>', silent = true, desc = 'NERDTree' },
      { '<LocalLeader>nf', '<cmd>NERDTreeFind<CR>', silent = true, desc = 'NERDTree reveal file' },
    },
  },
  {
    'tfnico/vim-gradle',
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
    init = function()
      vim.g.sexp_enable_insert_mode_mappings = 0
    end,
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
    init = function()
      vim.g.rails_projections = {
        ['script/*.rb'] = { test = 'spec/script/{}_spec.rb' },
        ['spec/script/*_spec.rb'] = { alternate = 'script/{}.rb' },
        ['app/lib/*.rb'] = { test = 'spec/lib/{}_spec.rb' },
      }
    end,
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
    lazy = false, -- its own [x / ]x mappings must exist from startup
    keys = {
      { '<C-k>', '<Plug>unimpairedMoveSelectionUp<Esc>gv', mode = 'x', silent = true },
      { '<C-j>', '<Plug>unimpairedMoveSelectionDown<Esc>gv', mode = 'x', silent = true },
    },
  },
  {
    'tpope/vim-vinegar',
  },
  {
    'tpope/vim-abolish',
  },
  {
    'vim-ruby/vim-ruby',
    init = function()
      vim.g.rubycomplete_buffer_loading = 1
      vim.g.ruby_indent_assignment_style = 'variable'
    end,
  },
  {
    'vim-scripts/groovyindent-unix',
  },
  {
    'vim-scripts/mako.vim',
  },
  {
    'tweekmonster/wstrip.vim',
    init = function()
      -- Don't highlight trailing whitespace; strip it on save, for lines you
      -- modified, in these languages.
      vim.g.wstrip_highlight = 0
      vim.api.nvim_create_autocmd('FileType', {
        pattern = { 'ruby', 'java', 'python', 'c', 'cpp', 'sql', 'puppet', 'rust' },
        callback = function(args) vim.b[args.buf].wstrip_auto = 1 end,
      })
    end,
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
    keys = {
      { '<LocalLeader>qp', ':call CrossPaste()<CR>', silent = true, desc = 'CrossPaste' },
      { '<LocalLeader>qb', ':call CrossPasteBlock()<CR>', silent = true, desc = 'CrossPaste block' },
      { '<LocalLeader>qq', ':call CrossPasteQuick()<CR>', silent = true, desc = 'CrossPaste quick' },
    },
  },
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {},
    keys = {
      { ']h', '<cmd>Gitsigns next_hunk<CR>', silent = true, desc = 'Next git hunk' },
      { '[h', '<cmd>Gitsigns prev_hunk<CR>', silent = true, desc = 'Previous git hunk' },
    },
  },
  {
    'HiPhish/rainbow-delimiters.nvim',
    init = function()
      -- Only enabled for clojure, matching the old rainbow_parentheses setup.
      vim.g.rainbow_delimiters = {
        condition = function(bufnr)
          return vim.bo[bufnr].filetype == 'clojure'
        end,
      }
    end,
  },
  {
    'lukas-reineke/indent-blankline.nvim',
    main = 'ibl',
    -- Off by default, like vim-indent-guides was; toggle with <leader>ig.
    opts = { enabled = false },
    keys = { { '<leader>ig', '<cmd>IBLToggle<cr>', desc = 'Toggle indent guides' } },
  },
  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {},
  },
  {
    'folke/trouble.nvim',
    cmd = 'Trouble',
    opts = {},
    keys = {
      { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Diagnostics (workspace)' },
      { '<leader>xb', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', desc = 'Diagnostics (buffer)' },
      { '<leader>xq', '<cmd>Trouble qflist toggle<cr>', desc = 'Quickfix list' },
    },
  },
  {
    'nvim-treesitter/nvim-treesitter-context',
    event = 'BufReadPost',
    opts = { max_lines = 3 },
  },
  {
    'github/copilot.vim',
    lazy = false,
    init = function()
      -- Off by default; toggle with <leader>aac.
      vim.g.copilot_enabled = 0
    end,
    keys = {
      {
        '<leader>aac',
        function()
          vim.g.copilot_enabled = (vim.g.copilot_enabled == 1 or vim.g.copilot_enabled == true) and 0 or 1
          print('Copilot completions ' .. (vim.g.copilot_enabled == 1 and 'enabled' or 'disabled'))
        end,
        silent = true,
        desc = 'Toggle Copilot completions',
      },
    },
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
        -- replacing the dropped syntax plugins
        "dockerfile", "yaml", "proto", "jsonnet", "terraform", "hcl", "puppet", "elixir",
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
