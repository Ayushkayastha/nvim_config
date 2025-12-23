return {
  'akinsho/flutter-tools.nvim',
  ft = 'dart',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'stevearc/dressing.nvim',
  },
  config = function()
    require('flutter-tools').setup {
      lsp = {
        color = {
          enable = true,
          foreground = true,
        },
      },
      debugger = {
        enable = true,
        -- register_configurations = function(paths)
        -- local dap = require('dap')
        -- dap.adapters.dart = {
        -- 	type = "executable",
        -- 	command = paths.flutter_bin,
        -- 	args = { "debug-adapter" },
        -- }
        -- dap.configurations.dart = {
        -- 	--put here config that you would find in .vscode/launch.json
        -- }
        -- If you want to load .vscode launch.json automatically run the following:
        -- require("dap.ext.vscode").load_launchjs()
        -- end,
      },
      dev_log = {
        enabled = true,
        filter = nil, -- optional callback to filter the log
        notify_errors = false, -- if there is an error whilst running then notify the user
        open_cmd = 'botright split', -- command to use to open the log buffer
        focus_on_open = true, -- focus on the newly opened log window
      },
    }
    vim.keymap.set('n', '<leader>fl', require('telescope').extensions.flutter.commands, { desc = 'flutter tools' })
    vim.keymap.set('n', '<leader>fd', '<cmd>FlutterLogToggle<CR>', { desc = 'flutter logs' })
  end,
}
