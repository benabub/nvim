return {
  'olimorris/codecompanion.nvim',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-treesitter/nvim-treesitter',
  },
  opts = {
    interactions = {
      chat = {
        adapter = 'ollama',
        opts = {
          ignore_system_prompt = true,
          system_prompt = '',
        },
      },
      inline = {
        adapter = 'ollama',
      },
    },
    adapters = {
      http = {
        ollama = function()
          return require('codecompanion.adapters').extend('ollama', {
            env = {
              url = 'http://127.0.0.1:11434',
            },
            schema = {
              model = {
                default = 'lua_notes:latest',
              },
            },
          })
        end,
      },
    },
  },
  cmd = { 'CodeCompanion', 'CodeCompanionChat', 'CodeCompanionActions' },
}
