local function branches()
    return vim.fn.systemlist(
        "git for-each-ref --format='%(refname:short)' refs/heads refs/remotes"
    )
end

local function diffview_staged()
    require("diffview").open()
end

local function diffview_selected_branch()
    local refs = branches()
    if vim.tbl_isempty(refs) then
        return
    end
    vim.ui.select(refs, {
        prompt = "Select base branch",
    }, function(branch)
        if branch then
            require("diffview").open(branch .. "...HEAD")
        end
    end)
end

local function diffview_two_branches()
    local refs = branches()
    if vim.tbl_isempty(refs) then
        return
    end
    vim.ui.select(refs, {
        prompt = "Select left (base) branch",
    }, function(base)
        if not base then
            return
        end
        vim.ui.select(refs, {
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

-- GitHub-PR-style side-by-side diffs
return {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-web-devicons" },
    keys = {
        {
            "<leader>gs",
            diffview_staged,
            desc = "Diff staged",
        },
        {
            "<leader>gc",
            diffview_commit,
            desc = "Diff commit",
        },
        {
            "<leader>gx",
            diffview_selected_branch,
            desc = "Diff vs selected branch",
        },
        {
            "<leader>gt",
            diffview_two_branches,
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
}
