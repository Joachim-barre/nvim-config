local M = {}

function M.setup()
    local ts = require("nvim-treesitter")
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

        require("nvim-treesitter").install({ filetype }):wait(300000)

        pcall(vim.treesitter.start, args.buf)
      end,
    })

end

return M
