-- filetypes Copilot never sees (the server doesn't attach, so no content is sent)
local excluded = {
  text = true, yaml = true, markdown = true, help = true,
  gitcommit = true, gitrebase = true,
}

---@type vim.lsp.Config
return {
  cmd = { "copilot-language-server", "--stdio" },
  root_dir = function(bufnr, on_dir)
    if excluded[vim.bo[bufnr].filetype] then return end
    on_dir(vim.fs.root(bufnr, ".git") or vim.fn.getcwd())
  end,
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
