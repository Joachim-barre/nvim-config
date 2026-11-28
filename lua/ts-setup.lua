local M = {}

function M.setup()
    local ts = require("nvim-treesitter")
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    ts.install({
        "c",
        "c_sharp", 
        "lua", 
        "vim", 
        "vimdoc", 
        "arduino", 
        "cpp", 
        "css",
        "html",
        "javascript",
        "comment",
        "json",
        "make",
        "python",
        "yaml",
        "xml",
        "rust"
    })

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        local filetype = vim.bo[args.buf].filetype

        pcall(vim.treesitter.start, args.buf)
      end,
    })

end

return M
