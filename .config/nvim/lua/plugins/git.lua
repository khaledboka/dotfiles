-- Git worktrees: switch between worktrees entirely from inside nvim
return {
    {
        "ThePrimeagen/git-worktree.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function(_, opts)
            require("git-worktree").setup(opts)
        end,
        opts = {
            change_directory_command = "cd",
            update_on_change = true,
            update_on_change_command = "e .",
            clearjumps_on_change = true,
        },
        keys = {
            {
                "<leader>gw",
                function()
                    local lines = vim.fn.systemlist(
                        "git worktree list --porcelain"
                    )
                    local worktrees = {}
                    for _, line in ipairs(lines) do
                        if line:sub(1, 8) == "worktree" then
                            table.insert(worktrees, line:sub(10))
                        end
                    end
                    vim.ui.select(worktrees, {
                        prompt = "Switch to worktree",
                        format_item = function(path)
                            return vim.fn.fnamemodify(path, ":~")
                        end,
                    }, function(path)
                        if path then
                            require("git-worktree").switch_worktree(path)
                        end
                    end)
                end,
                desc = "Worktree: Switch",
            },
        },
    },
}