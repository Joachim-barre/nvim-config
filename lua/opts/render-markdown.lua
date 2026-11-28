vim.api.nvim_create_autocmd("VimEnter", {
    pattern = "*",
    callback = function()
        vim.cmd(":hi RenderMarkdownCode guibg=NvimDarkGray3 guifg=NONE")
        vim.cmd(":hi Title guifg=LightGray")
    end
})

return {
    preset = 'obsidian',
    link = {
        custom = {
            docs_rs = { icon = " ", pattern = 'docs%.rs' }
        }
    }
}
