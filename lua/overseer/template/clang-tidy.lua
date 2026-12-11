return {
    name = "clang-tidy",
    params = {
        cmd = {
            type = "list",
            delimiter = " ",
            desc = "Full clang-tidy command",
            default = { "run-clang-tidy", "-p", "build" },
        },
        cwd = {
            type = "string",
            desc = "Working directory",
            optional = true,
        },
    },
    builder = function(params)
        return {
            cmd = params.cmd,
            cwd = params.cwd or vim.fn.getcwd(),
            components = {
                { "open_output", on_start = "always", direction = "dock" },
                { "on_output_parse", errorformat = "%f:%l:%c: %t%*[^:]: %m" },
                { "on_output_quickfix", errorformat = "%f:%l:%c: %t%*[^:]: %m", items_only = false, open_on_exit = "always" },
                { "on_result_diagnostics_trouble", close = true },
                "default",
            },
        }
    end,
}
