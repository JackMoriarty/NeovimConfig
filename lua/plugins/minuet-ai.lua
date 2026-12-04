return {
  "milanglacier/minuet-ai.nvim",
  config = function()
    require("minuet").setup({
      provider = "openai_fim_compatible",
      n_completions = 1, -- recommend for local model for resource saving
      provider_options = {
        openai_fim_compatible = {
          name = "ollama",
          end_point = "http://127.0.0.1:11434/v1/completions",
          api_key = function()
            return "TERM"
          end,
          model = "qwen2.5-coder:1.5b",
          optional = {
            max_tokens = 56,
            top_p = 0.9,
          },
        },
      },
    })
    require("lualine").setup({
      sections = {
        lualine_x = {
          {
            require("minuet.lualine"),
            -- the follwing is the default configuration
            -- the name displayed in the lualine. Set to "provider", "model" or "both"
            -- display_name = 'both',
            -- separator between provider and model name for option "both"
            -- provider_model_separator = ':',
            -- whether show display_name when no completion requests are active
            -- display_on_idle = false,
          },
          "encoding",
          "fileformat",
          "filetype",
        },
      },
    })
  end,
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
}
