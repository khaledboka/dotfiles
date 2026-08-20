local pause_on_raised = function()
    require("dap").defaults.fallback.exception_breakpoints = { "raised" }
end
local reset_exception_breakpoints = function()
    require("dap").defaults.fallback.exception_breakpoints = {}
end

return {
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
}
