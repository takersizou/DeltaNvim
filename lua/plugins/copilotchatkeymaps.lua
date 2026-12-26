vim.api.nvim_create_user_command("Chat", function()
  vim.cmd("CopilotChatToggle")
end, {
  desc = "Toggle Copilot Chat",
})

vim.api.nvim_create_user_command("Newchat", function()
  vim.cmd("CopilotChatOpen")
end, {
  desc = "Open Copilot Chat",
})

vim.api.nvim_create_user_command("Prompts", function()
  vim.cmd("CopilotChatPrompts")
end, {
  desc = "View or select Copilot Chat prompts",
})

vim.api.nvim_create_user_command("Models", function()
  vim.cmd("CopilotChatModels")
end, {
  desc = "View or select Copilot Chat models",
})

vim.api.nvim_create_user_command("Stopchat", function()
  vim.cmd("CopilotChatStop")
end, {
  desc = "Stop current Copilot Chat output",
})

vim.api.nvim_create_user_command("Loadchat", function(opts)
  vim.cmd("CopilotChatLoad " .. opts.args)
end, {
  nargs = "?",
  desc = "Load Copilot Chat history",
})
