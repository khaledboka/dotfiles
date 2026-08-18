local function get_branches()
    return vim.fn.systemlist(
        "git for-each-ref --format='%(refname:short)' refs/heads refs/remotes"
    )
end

local function diffview_staged()
    require("diffview").open()
end

local function diffview_selected_branch()
    local branches = get_branches()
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

local function diffview_branches()
    local branches = get_branches()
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

local function diffview_commit()
    local branch = vim.fn.systemlist("git branch --show-current")[1]
    if not branch or branch == "" then
        return
    end
    local commits = vim.fn.systemlist("git log " .. branch .. " --oneline -30")
    if vim.tbl_isempty(commits) then
        return
    end
    vim.ui.select(commits, {
        prompt = "Select commit",
    }, function(commit)
        if commit then
            local hash = commit:match("^%S+")
            require("diffview").open(hash .. "^!")
        end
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
                    local lines =
                        vim.fn.systemlist("git worktree list --porcelain")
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
                "<leader>gs",
                diffview_staged,
                desc = "Diff staged",
            },
            {
                "<leader>gv",
                "<Cmd>Git<CR>",
                desc = "Git Status",
            },
            {
                "<leader>gc",
                diffview_commit,
                desc = "Diff commit",
            },
            {
                "<leader>gb",
                diffview_selected_branch,
                desc = "Diff vs selected branch",
            },
            {
                "<leader>gt",
                diffview_branches,
                desc = "Diff two branches",
            },
            {
                "<leader>gq",
                "<Cmd>DiffviewClose<CR>",
                desc = "Close diff",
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
