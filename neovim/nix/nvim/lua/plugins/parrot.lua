return {
  "parrot.nvim",
  cmd = {
    "PrtChatNew", "PrtChatToggle", "PrtChatFinder",
    "PrtRewrite", "PrtAppend", "PrtPrepend", "PrtEdit",
    "PrtModel", "PrtProvider", "PrtInfo",
  },
  keys = {
    { "<leader>pr", ":<C-u>'<,'>PrtRewrite ", mode = "v",          desc = "Parrot Rewrite Selection" },
    { "<leader>pe", ":<C-u>'<,'>PrtEdit<CR>", mode = "v",          desc = "Parrot Edit Selection" },
    { "<leader>pc", "<cmd>PrtChatToggle<CR>", mode = { "n", "v" }, desc = "Parrot Toggle Chat" },
  },
  before = function()
    require("lze").trigger_load("fzf-lua")
  end,
  after = function()
    require("parrot").setup({
      providers = {
        ollama = {
          name = "ollama",
          api_key = "",
          headers = { ["Content-Type"] = "application/json" },
          resolve_api_key = function() return true end,
          models = { "qwen3.5:9b" },
          params = {
            chat = { temperature = 0.7, top_p = 0.9, num_ctx = 4096, min_p = 0.05 },
            command = { temperature = 0.2, top_p = 0.9, num_ctx = 4096, min_p = 0.05, max_tokens = 1024 },
          },
          preprocess_payload = function(payload)
            -- Ollama's /api/chat reads sampling settings from `options`
            local options = { num_predict = payload.max_tokens }
            for _, key in ipairs({ "temperature", "top_p", "min_p", "num_ctx" }) do
              options[key], payload[key] = payload[key], nil
            end
            payload.max_tokens = nil
            payload.options = options
            payload.think = false
            payload.keep_alive = "30m"
            return payload
          end,
          process_stdout = function(response)
            local ok, data = pcall(vim.json.decode, response)
            if ok and data.message and data.message.content then
              return data.message.content
            end
          end,
        },
      },
    })
  end,
}
