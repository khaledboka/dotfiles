local pause_on_raised = function()
    require("dap").defaults.fallback.exception_breakpoints = { "raised" }
end
local reset_exception_breakpoints = function()
    require("dap").defaults.fallback.exception_breakpoints = {}
end
return {
    {
        "mfussenegger/nvim-dap",
        keys = {
            {
                "<leader>dd",
                group = "Exceptions",
            },
            {
                "<leader>ddr",
                pause_on_raised,
                desc = "DAP: Pause on raised exceptions",
            },
            {
                "<leader>ddx",
                reset_exception_breakpoints,
                desc = "DAP: Reset exception breakpoints",
            },
        },
    },
    {
        "rcarriga/nvim-dap-ui",
        opts = {
            layouts = {
                {
                    elements = {
                        { id = "repl", size = 0.2 },
                        { id = "breakpoints", size = 0.2 },
                        { id = "scopes", size = 0.2 },
                        { id = "expressions", size = 0.2 },
                        { id = "stacks", size = 0.2 },
                    },
                    size = 20, -- Height
                    position = "bottom",
                },
            },
        },
    },
}
