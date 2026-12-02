-- Formatting and linting, replacing ALE and vim-codefmt.
--
-- Formatters (conform.nvim), run with <leader>af:
--   sh      shfmt -i 2, skipped in repos containing a .shfmt_disable file
--   bzl     buildifier
--   ruby    rubocop, when a .rubocop.yml exists
--   elixir  mix format
--   python  black, when the project's Pipfile mentions black
--   terraform  terraform fmt
-- On save: bzl and terraform always format; everything else only formats in
-- repos containing an empty .ale_fix_on_save file (name kept from the ALE era).
--
-- Linters (nvim-lint): shellcheck, puppet-lint, rubocop (when .rubocop.yml exists).
local function find_up(name, bufnr)
  local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
  if dir == '' then dir = vim.fn.getcwd() end
  return vim.fs.find(name, { upward = true, path = dir })[1]
end

return {
  {
    'stevearc/conform.nvim',
    event = 'BufWritePre',
    keys = {
      {
        '<leader>af',
        function() require('conform').format({ async = true, lsp_format = 'fallback' }) end,
        mode = { 'n', 'x' },
        desc = 'Format buffer',
      },
      { '<leader>ai', '<cmd>ConformInfo<cr>', desc = 'Formatter info' },
    },
    opts = {
      formatters_by_ft = {
        sh = function(bufnr)
          if find_up('.shfmt_disable', bufnr) then return {} end
          return { 'shfmt' }
        end,
        bzl = { 'buildifier' },
        ruby = function(bufnr)
          if find_up('.rubocop.yml', bufnr) then return { 'rubocop' } end
          return {}
        end,
        elixir = { 'mix' },
        python = function(bufnr)
          local pipfile = find_up('Pipfile', bufnr)
          if pipfile and table.concat(vim.fn.readfile(pipfile), '\n'):find('black', 1, true) then
            return { 'black' }
          end
          return {}
        end,
        terraform = { 'terraform_fmt' },
      },
      formatters = {
        shfmt = { prepend_args = { '-i', '2' } },
      },
      format_on_save = function(bufnr)
        local ft = vim.bo[bufnr].filetype
        if ft == 'bzl' or ft == 'terraform' or find_up('.ale_fix_on_save', bufnr) then
          return { timeout_ms = 3000, lsp_format = 'never' }
        end
      end,
    },
  },
  {
    'mfussenegger/nvim-lint',
    event = { 'BufReadPost', 'BufNewFile' },
    keys = {
      { '<leader>al', function() require('lint').try_lint() end, desc = 'Lint buffer' },
      { '<leader>an', function() vim.diagnostic.jump({ count = 1, float = true }) end, desc = 'Next diagnostic' },
      { '<leader>aj', function() vim.diagnostic.jump({ count = 1, float = true }) end, desc = 'Next diagnostic' },
      { '<leader>ap', function() vim.diagnostic.jump({ count = -1, float = true }) end, desc = 'Previous diagnostic' },
      { '<leader>ak', function() vim.diagnostic.jump({ count = -1, float = true }) end, desc = 'Previous diagnostic' },
    },
    config = function()
      local lint = require('lint')
      lint.linters_by_ft = {
        sh = { 'shellcheck' },
        puppet = { 'puppet-lint' },
      }
      local function run()
        local ft = vim.bo.filetype
        local names = lint.linters_by_ft[ft]
        if ft == 'ruby' then
          names = find_up('.rubocop.yml', 0) and { 'rubocop' } or nil
        end
        -- Skip linters that aren't installed instead of erroring (ALE was silent).
        names = vim.tbl_filter(function(n) return vim.fn.executable(n) == 1 end, names or {})
        if #names > 0 then lint.try_lint(names) end
      end
      vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufWritePost', 'InsertLeave' }, {
        group = vim.api.nvim_create_augroup('user_lint', { clear = true }),
        callback = run,
      })
    end,
  },
}
