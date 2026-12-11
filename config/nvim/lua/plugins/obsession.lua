-- Per-tmux-pane sessions. Each Neovim running in a tmux pane records its
-- windows, buffers, cursor positions and working directory with vim-obsession
-- to its own file under stdpath('state')/tmux-sessions, and tags the pane with
-- that file (@nvim-session). tmux/resurrect-save-sessions then saves the pane
-- as `nvim -S <file>`, so a tmux-resurrect restore reopens it where it was;
-- the restored Neovim keeps recording to the same file.
--
-- Not recorded: Neovim outside tmux or without a UI, inside Neovim's own
-- :terminal, reading stdin (including `nvim +Man!`), diff mode, and git's
-- commit/rebase editor. Session files unused for 30 days are deleted.

local dir = vim.fn.stdpath('state') .. '/tmux-sessions'
local max_age_seconds = 30 * 24 * 60 * 60

local function set_pane_tag(path, sync)
  local cmd = { 'tmux', 'set', '-p', '-t', vim.env.TMUX_PANE }
  if path then
    vim.list_extend(cmd, { '@nvim-session', path })
  else
    vim.list_extend(cmd, { '-u', '@nvim-session' })
  end
  if sync then
    vim.fn.system(cmd)
  else
    vim.fn.jobstart(cmd)
  end
end

local function prune_old_sessions()
  local now = os.time()
  for name, kind in vim.fs.dir(dir) do
    local path = dir .. '/' .. name
    local stat = vim.uv.fs_stat(path)
    if kind == 'file' and stat and now - stat.mtime.sec > max_age_seconds then
      os.remove(path)
    end
  end
end

local function should_record(read_stdin)
  if read_stdin or vim.wo.diff or #vim.api.nvim_list_uis() == 0 then
    return false
  end
  if vim.v.this_session ~= '' then
    return false -- started with -S on a session that isn't an Obsession one
  end
  for _, file in ipairs(vim.fn.argv()) do
    if vim.fn.fnamemodify(file, ':p'):find('/.git/', 1, true) then
      return false
    end
  end
  return true
end

return {
  {
    'tpope/vim-obsession',
    lazy = false,
    init = function()
      if not vim.env.TMUX_PANE or vim.env.NVIM then
        return
      end
      local group = vim.api.nvim_create_augroup('TmuxPaneSession', { clear = true })
      local read_stdin = false
      local tagged = false

      vim.api.nvim_create_autocmd('StdinReadPre', {
        group = group,
        callback = function()
          read_stdin = true
        end,
      })

      vim.api.nvim_create_autocmd('VimEnter', {
        group = group,
        callback = function()
          if vim.g.this_obsession then
            -- Restored with `nvim -S <file>`: Obsession resumed recording.
            set_pane_tag(vim.g.this_obsession)
            tagged = true
          elseif should_record(read_stdin) then
            vim.fn.mkdir(dir, 'p')
            prune_old_sessions()
            local path = string.format('%s/%s-%d.vim', dir, os.date('%Y%m%d-%H%M%S'), vim.fn.getpid())
            vim.cmd('silent Obsess ' .. vim.fn.fnameescape(path))
            set_pane_tag(path)
            tagged = true
          else
            set_pane_tag(nil) -- clear any tag left by an earlier Neovim
          end
        end,
      })

      -- On quit, untag the pane so it's saved as a shell again. The session
      -- file is kept: a resurrect snapshot taken earlier may still point at it.
      vim.api.nvim_create_autocmd('VimLeavePre', {
        group = group,
        callback = function()
          if tagged then
            set_pane_tag(nil, true)
          end
        end,
      })
    end,
  },
}
