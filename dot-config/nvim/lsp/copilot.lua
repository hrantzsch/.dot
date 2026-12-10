---@type vim.lsp.Config
return {
  cmd = { "copilot-language-server", "--stdio" },
  -- allowlist: the server only attaches (and only sees content) for these filetypes
  filetypes = { "lua", "python", "clojure" },
  -- only inside git repos, so the workspace is never $HOME or some random cwd
  root_markers = { ".git" },
  workspace_required = true,
  init_options = {
    editorInfo = { name = "Neovim", version = tostring(vim.version()) },
    editorPluginInfo = { name = "Neovim", version = tostring(vim.version()) },
  },
  settings = { telemetry = { telemetryLevel = "off" } },
  on_attach = function(client, bufnr)
    -- device flow: show the one-time code, then let the server open the browser
    vim.api.nvim_buf_create_user_command(bufnr, "CopilotSignIn", function()
      client:request("signIn", vim.empty_dict(), function(err, res)
        if err then return vim.notify(err.message, vim.log.levels.ERROR) end
        if res.status == "AlreadySignedIn" then return vim.notify("Already signed in as " .. res.user) end
        vim.fn.setreg("+", res.userCode)
        vim.notify("Code " .. res.userCode .. " copied to clipboard, opening browser")
        client:exec_cmd(res.command, { bufnr = bufnr })
      end)
    end, { desc = "Sign in to GitHub Copilot" })
  end,
}
