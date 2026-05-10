vim.api.nvim_create_user_command("NeovimTypingPractice", function ()
    package.loaded["neovim-typing-practice"] = nil

    require("neovim-typing-practice").Start()
end, {})
