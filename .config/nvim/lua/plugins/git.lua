local function git_branches()
    return vim.fn.systemlist("git for-each-ref --format='%(refname:short)' refs/heads refs/remotes")
end

local function diffview_pr()
    local branches = git_branches()
    if vim.tbl_isempty(branches) then
        return
    end
    vim.ui.select(branches, {
        prompt = "Select base branch",
    }, function(branch)
        if branch then
            require("diffview").open(branch .. "...HEAD")
        end
    end)
end

local function diffview_two()
    local branches = git_branches()
    if vim.tbl_isempty(branches) then
        return
    end
    vim.ui.select(branches, {
        prompt = "Select left (base) branch",
    }, function(base)
        if not base then
            return
        end
        vim.ui.select(branches, {
            prompt = "Select right (compare) branch",
        }, function(compare)
            if compare then
                require("diffview").open(base .. "..." .. compare)
            end
        end)
    end)
end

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
    -- GitHub-PR-style side-by-side diffs
    {
        "sindrets/diffview.nvim",
        dependencies = { "nvim-web-devicons" },
        keys = {
            {
                "<leader>gvd",
                diffview_pr,
                desc = "Diff PR (base..compare)",
            },
            {
                "<leader>gvb",
                diffview_two,
                desc = "Diff two branches",
            },
            {
                "<leader>gvs",
                "<Cmd>DiffviewOpen<CR>",
                desc = "Diff unstaged + staged",
            },
        },
        opts = {
            enhanced_diff_hl = true,
            view = {
                default = {
                    layout = "diff2_horizontal",
                },
            },
        },
    },
}
