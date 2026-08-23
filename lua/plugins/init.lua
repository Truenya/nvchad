return {
  {
    "NeogitOrg/neogit",
    lazy = true,
    dependencies = {
      "nvim-lua/plenary.nvim", -- required

      -- Only one of these is needed.
      "sindrets/diffview.nvim", -- optional

      -- Only one of these is needed.
      "nvim-telescope/telescope.nvim", -- optional
    },
    cmd = "Neogit",
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" },
    },
  },
  {
    "jose-elias-alvarez/null-ls.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
  },
  {
    "zk-org/zk-nvim",
    lazy = false,
    config = function()
      require("zk").setup {
        picker = "telescope", -- удобный fuzzy-поиск
        lsp = {
          config = { cmd = { "zk", "lsp" }, filetypes = { "markdown" } },
          auto_attach = { enabled = true },
        },
      }
    end,
  },
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- uncomment for format on save
    opts = require "configs.conform",
  },
  -- {
  --   "TabbyML/vim-tabby",
  --   lazy = false,
  --   dependencies = { "neovim/nvim-lspconfig" },
  --   init = function()
  --     -- команда, которую плагин будет вызывать для старта сервера
  --     vim.g.tabby_agent_start_command = { "npx", "tabby-agent", "--stdio" }
  --     -- автоматически показывать подсказки
  --     vim.g.tabby_inline_completion_trigger = "auto"
  --   end,
  -- },
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "go",
      },
    },
  },
  {
    "mbbill/undotree",
  },
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      { "nvim-lua/plenary.nvim" },
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        run = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build",
      },
    },
    init = function()
      local builtin = require "telescope.builtin"
      vim.keymap.set("n", "<leader>li", builtin.lsp_implementations)
    end,
  },
  {
    "sindrets/diffview.nvim",
    lazy = false,
  },
  { "MunifTanjim/nui.nvim" },
  -- {
  --   "milanglacier/minuet-ai.nvim",
  --   lazy = false,
  --   dependencies = { "nvim-lua/plenary.nvim" },
  --   event = "InsertEnter", -- стартуем только в режиме ввода
  --   config = function()
  --     require("vectorcode").setup {
  --       -- number of retrieved documents
  --       n_query = 1,
  --     }
  --
  --     -- roughly equate to 2000 tokens for LLM
  --     local RAG_Context_Window_Size = 4000
  --     require("minuet").setup {
  --       virtualtext = {
  --         auto_trigger_ft = { "*" },
  --         enabled = true,
  --         keymap = {
  --           accept = "<C-.>",
  --           next = "C-/",
  --           dismiss = "C-,",
  --         },
  --       },
  --       -- 1) выбираем «FIM-совместимый» провайдер
  --       provider = "openai_fim_compatible",
  --       n_completions = 1,
  --
  --       -- 2) описываем сам провайдер
  --       provider_options = {
  --         openai_fim_compatible = {
  --           name = "CodeComplete",
  --           end_point = "http://192.168.1.2:11434/v1/completions",
  --           model = "qwen2.5-coder:14b",
  --           stream = false,
  --           -- Ollama не требует реального ключа, но поле должно быть ≠ nil
  --           api_key = "TERM",
  --           optional = {
  --             max_tokens = 32768,
  --             top_p = 0.9,
  --             -- stop = { "}" },
  --           },
  --           -- template = {
  --           --   prompt = function(pref, suff, _)
  --           --     local has_vc, vectorcode_config = pcall(require, "vectorcode.config")
  --           --     local vectorcode_cacher = nil
  --           --     if has_vc then
  --           --       vectorcode_cacher = vectorcode_config.get_cacher_backend()
  --           --     end
  --           --     local prompt_message = ""
  --           --     if has_vc then
  --           --       for _, file in ipairs(vectorcode_cacher.query_from_cache(0)) do
  --           --         prompt_message = prompt_message .. "<|file_sep|>" .. file.path .. "\n" .. file.document
  --           --       end
  --           --     end
  --           --
  --           --     prompt_message = vim.fn.strcharpart(prompt_message, 0, RAG_Context_Window_Size)
  --           --     full = prompt_message .. "<|fim_prefix|>" .. pref .. "<|fim_suffix|>" .. suff .. "<|fim_middle|>"
  --           --     -- vim.schedule(function()
  --           --     --   vim.api.nvim_echo(
  --           --     --     { { "----- FULL PROMPT -----\n" .. full .. "\n----- END -----\n", "WarningMsg" } },
  --           --     --     false,
  --           --     --     {}
  --           --     --   )
  --           --     -- end)
  --           --     return full
  --           --   end,
  --           --   suffix = false,
  --           -- },
  --         },
  --       },
  --
  --       -- 3) параметры окна контекста
  --       context_window = 65536,
  --       context_ratio = 0.5, -- 50% до курсора, 50% после
  --
  --       -- 4) частота запросов
  --       throttle = 400, -- ms
  --       debounce = 150, -- ms
  --       request_timeout = 150, -- сек
  --
  --       -- 5) фронтенд (если используете nvchad cmp)
  --       cmp = {
  --         -- иконка в списке nvim-cmp
  --         kind_text = "Granite4",
  --       },
  --       notify = "error",
  --     }
  --   end,
  -- },
  {
    "mfussenegger/nvim-lint",
    event = { "BufWritePost", "BufReadPost", "InsertLeave" },
    config = function(_, _)
      local lint = require "lint"

      lint.linters_by_ft = {
        go = { "golangcilint" },
        python = { "ruff" },
      }

      local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

      vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
        group = lint_augroup,
        callback = function()
          lint.try_lint()
        end,
      })

      -- ручной вызов: <leader> l
      vim.keymap.set("n", "<leader>l", function()
        lint.try_lint()
      end, { desc = "Trigger linting for current file" })
    end,
  },
}
