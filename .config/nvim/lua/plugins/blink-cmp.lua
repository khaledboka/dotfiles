return {
    "saghen/blink.cmp",
    opts = {
        completion = {
            menu = {
                border = "rounded",
                winhighlight = "Normal:None,FloatBorder:None,CursorLine:BlinkCmpMenuSelection,Search:None",
                draw = {
                    columns = {
                        { "kind_icon" },
                        { "label", "label_description", gap = 1 },
                        { "kind" },
                        { "source_id" },
                    },
                    components = {
                        source_id = {
                            highlight = "None",
                        },
                    },
                },
            },
            documentation = {
                window = {
                    border = "rounded",
                },
            },
        },
    },
}
