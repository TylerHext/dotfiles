return {
  {
    'NeogitOrg/neogit',
    dependencies = {
      'nvim-lua/plenary.nvim', -- required
      'sindrets/diffview.nvim', -- optional - Diff integration
      'nvim-telescope/telescope.nvim', -- optional
    },
    config = function()
      local neogit = require 'neogit'

      neogit.setup {
        -- Neogit refreshes its internal state after specific events, which can be expensive depending on the repository size.
        -- Disabling `auto_refresh` will make it so you have to manually refresh the status after you open it.
        auto_refresh = true,
        -- Change the default way of opening neogit
        kind = 'tab',
        -- The time after which an output console is shown for slow running commands
        console_timeout = 2000,
        -- Automatically show console if a command takes more than console_timeout milliseconds
        auto_show_console = true,
        integrations = {
          diffview = true,
        },
      }

      -- Keybindings
      vim.keymap.set('n', '<leader>gs', neogit.open, { desc = '[G]it [S]tatus (Neogit)' })
      vim.keymap.set('n', '<leader>gc', function()
        neogit.open { 'commit' }
      end, { desc = '[G]it [C]ommit' })
      vim.keymap.set('n', '<leader>gl', function()
        neogit.open { 'log' }
      end, { desc = '[G]it [L]og' })
    end,
  },
}
