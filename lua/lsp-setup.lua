local M = {}

function M.setup()
    local lsp_tbl = vim.g.profile["lsp"] or {}
    local config = lsp_tbl["config"] or {}
    vim.cmd([[
    augroup _cpp_module
    autocmd!
    autocmd BufRead,BufEnter *.mxx set filetype=cpp
    autocmd BufRead,BufEnter *.cppm set filetype=cpp
    autocmd BufRead,BufEnter *.ixx set filetype=cpp
    augroup end
    ]])
    local protocol = require('vim.lsp.protocol')
    local capabilities = require('cmp_nvim_lsp').default_capabilities()

    vim.lsp.config("omnisharp", {
        cmd = { "dotnet", vim.fn.stdpath "data" .. "/mason/packages/omnisharp/libexec/OmniSharp.dll" },
        root_dir = function ()
            return vim.loop.cwd() -- current working directory
        end,
    })

    for name, v in pairs(config) do
        if v.enabled then
            vim.lsp.config(name, {
                capabilities= capabilities
            })
            if not (v.config == nil) then
                vim.lsp.config(name, v.config)
            end

            vim.lsp.enable(name)
        end
    end

    vim.diagnostic.config({ 
        virtual_text = true,
        severity_sort = true
    })

    vim.o.updatetime = 250

    vim.api.nvim_create_autocmd("CursorHold", {
        callback = function()
            vim.diagnostic.open_float(nil, {
                focusable = true,
                close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
                border = 'rounded',
                source = 'always',
                prefix = '',
                scope = 'cursor',
            })
        end
    })

    vim.cmd("autocmd VimEnter * hi NormalFloat guibg=dark")

    if lsp_tbl["inlay_hints"] then
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
                vim.lsp.inlay_hint.enable()
            end,
        })
    end
    vim.cmd("autocmd VimEnter * hi LspInlayHint gui=dim,nocombine guifg=DarkGray")
    vim.keymap.set("n", "K", function ()
        vim.lsp.buf.hover({
            border = "rounded"
        })
    end, { desc = "Hover documentation" })
end

return M
