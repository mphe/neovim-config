local use_treesitter_fold = false
local use_treesitter_indent = {
    cpp = true,
}
local use_treesitter_highlight = {
    markdown = true,
    markdown_inline = true,
    vimdoc = true,
    ["copilot-chat"] = true,
    qml = true,
    yaml = true,
}

vim.api.nvim_create_autocmd('FileType', {
    pattern = {
        "markdown",
        "markdown_inline",
        "vimdoc",
        "copilot-chat",
        "qml",
        "yaml",
        "cpp",
    },
    callback = function(ev)
        -- syntax highlighting, provided by Neovim
        if use_treesitter_highlight[ev.match] then
            vim.treesitter.start()

            -- Keep normal syntax highlighting because sometimes they complement each other
            vim.bo[ev.buf].syntax = 'ON'
        end

        -- folds, provided by Neovim
        if use_treesitter_fold then
            vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
            vim.wo.foldmethod = 'expr'
        end

        -- indentation, provided by nvim-treesitter
        if use_treesitter_indent[ev.match] then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})
