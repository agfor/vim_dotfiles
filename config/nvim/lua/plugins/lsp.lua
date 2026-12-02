-- Neovim-native LSP (0.11+ API). Ported from the old config/nvim/init.vim,
-- minus the Telescope pickers: results now go to the quickfix list.
return {
  {
    'neovim/nvim-lspconfig',
    config = function()
      -- Java: custom wrapper around the jdtls protocol.
      local home = vim.env.HOME
      local bundles = { home .. '/language-servers/java/extensions/debug.jar' }
      vim.list_extend(bundles, vim.split(
        vim.fn.glob(home .. '/language-servers/java/extensions/test/extension/server/*.jar'), '\n'))
      vim.lsp.config('jdtls', {
        cmd = { 'java-language-server', '--heap-max', '8G' },
        init_options = { bundles = bundles },
      })

      -- Only enable servers whose binary is installed.
      local servers = {
        { name = 'jdtls', exe = 'java-language-server' },
        { name = 'gopls', exe = 'gopls' },
        { name = 'bashls', exe = 'bash-language-server' },
      }
      for _, s in ipairs(servers) do
        if vim.fn.executable(s.exe) == 1 then
          vim.lsp.enable(s.name)
        end
      end

      vim.diagnostic.config({ virtual_text = true, signs = true, severity_sort = true })

      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('user_lsp_attach', { clear = true }),
        callback = function(args)
          local bufnr = args.buf
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          local function map(mode, lhs, rhs)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true })
          end
          vim.wo.signcolumn = 'yes'

          -- Navigation
          map('n', 'gD', vim.lsp.buf.declaration)
          map('n', 'gd', vim.lsp.buf.definition)
          map('n', '<Leader>D', vim.lsp.buf.type_definition)
          -- Information
          map('n', 'K', vim.lsp.buf.hover)
          map('n', 'gi', vim.lsp.buf.implementation)
          map('n', 'gr', vim.lsp.buf.references)
          map('n', '<Leader>ds', vim.lsp.buf.document_symbol)
          -- Diagnostics ([d / ]d are Neovim defaults)
          map('n', '<Leader>e', vim.diagnostic.open_float)
          map('n', '<Leader>q', vim.diagnostic.setloclist)
          -- Refactoring
          map('n', '<Leader>rn', vim.lsp.buf.rename)
          map('n', '<Leader>ca', vim.lsp.buf.code_action)
          -- Workspaces
          map('n', '<Leader>wa', vim.lsp.buf.add_workspace_folder)
          map('n', '<Leader>wr', vim.lsp.buf.remove_workspace_folder)
          map('n', '<Leader>wl', function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end)

          if client and client:supports_method('textDocument/formatting') then
            map({ 'n', 'x' }, '<Leader>fd', function() vim.lsp.buf.format({ async = true }) end)
          end

          if client and client:supports_method('textDocument/documentHighlight') then
            vim.cmd([[
              hi LspReferenceRead cterm=bold ctermbg=red guibg=LightYellow
              hi LspReferenceText cterm=bold ctermbg=red guibg=LightYellow
              hi LspReferenceWrite cterm=bold ctermbg=red guibg=LightYellow
            ]])
            local grp = vim.api.nvim_create_augroup('lsp_document_highlight_' .. bufnr, { clear = true })
            vim.api.nvim_create_autocmd('CursorHold', { group = grp, buffer = bufnr, callback = vim.lsp.buf.document_highlight })
            vim.api.nvim_create_autocmd('CursorMoved', { group = grp, buffer = bufnr, callback = vim.lsp.buf.clear_references })
          end
        end,
      })

      -- Servers may miss changes to files like Java resources, so tell every
      -- active server whenever a file is written.
      vim.api.nvim_create_autocmd({ 'BufWritePost', 'FileWritePost' }, {
        group = vim.api.nvim_create_augroup('user_lsp_file_changed', { clear = true }),
        callback = function(args)
          local uri = vim.uri_from_fname(vim.fn.fnamemodify(vim.api.nvim_buf_get_name(args.buf), ':p'))
          for _, client in ipairs(vim.lsp.get_clients()) do
            client:notify('workspace/didChangeWatchedFiles', { changes = { { uri = uri, type = 2 } } })
          end
        end,
      })

      vim.api.nvim_create_user_command('Symbols', function(o)
        vim.lsp.buf.workspace_symbol(o.args)
      end, { nargs = 1 })
    end,
  },
}
