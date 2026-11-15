local function read_java(home)
    local ok, lines = pcall(vim.fn.readfile, home .. "/release")
    if not ok then
        return nil
    end

    for _, line in ipairs(lines) do
        local version = line:match('^JAVA_VERSION="([^"]+)"')
        local major = version and version:match("^(%d+)")
        if major then
            return {
                home = home,
                major = tonumber(major),
                bin = home .. "/bin/java",
            }
        end
    end
end

local function java_homes()
    local found, seen = {}, {}

    local function add(home)
        if not home or home == "" then
            return
        end
        home = vim.uv.fs_realpath(home) or home
        if seen[home] then
            return
        end
        seen[home] = true

        local info = read_java(home)
        if info then
            table.insert(found, info)
        end
    end

    add(vim.env.JAVA_HOME)

    local java = vim.fn.exepath("java")
    if java ~= "" then
        java = vim.uv.fs_realpath(java) or java
        add((java:gsub("/bin/java$", "")))
    end

    for _, pattern in ipairs({
        "/usr/lib/jvm/*",
        "/opt/homebrew/opt/openjdk*/libexec/openjdk.jdk/Contents/Home",
        "/usr/local/opt/openjdk*/libexec/openjdk.jdk/Contents/Home",
        "/Library/Java/JavaVirtualMachines/*/Contents/Home",
    }) do
        for _, home in ipairs(vim.fn.glob(pattern, false, true)) do
            add(home)
        end
    end

    table.sort(found, function(a, b)
        return a.major < b.major
    end)
    return found
end

local function launcher(homes)
    for i = #homes, 1, -1 do
        if homes[i].major >= 21 then
            return homes[i]
        end
    end
end

return {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
        opts.cmd = opts.cmd or {}
        if opts.cmd[1] == nil or opts.cmd[1] == "" then
            opts.cmd[1] = vim.fn.stdpath("data") .. "/mason/bin/jdtls"
        end

        local homes = java_homes()
        local java21 = launcher(homes)

        local has_java_exec = false
        for _, arg in ipairs(opts.cmd) do
            has_java_exec = has_java_exec or arg == "--java-executable"
        end
        if java21 and not has_java_exec then
            table.insert(opts.cmd, "--java-executable")
            table.insert(opts.cmd, java21.bin)
        elseif not java21 then
            vim.notify(
                "jdtls requires Java 21+; install openjdk-21-jdk",
                vim.log.levels.WARN
            )
        end

        local default_home = vim.env.JAVA_HOME
        if default_home then
            default_home = vim.uv.fs_realpath(default_home) or default_home
        end

        local runtimes, seen = {}, {}
        for _, info in ipairs(homes) do
            if not seen[info.major] then
                seen[info.major] = true
                table.insert(runtimes, {
                    name = "JavaSE-" .. info.major,
                    path = info.home,
                    default = info.home == default_home,
                })
            end
        end

        if #runtimes > 0 then
            local has_default = false
            for _, runtime in ipairs(runtimes) do
                has_default = has_default or runtime.default
            end
            if not has_default then
                runtimes[#runtimes].default = true
            end

            opts.settings = opts.settings or {}
            opts.settings.java = opts.settings.java or {}
            opts.settings.java.configuration =
                opts.settings.java.configuration or {}
            opts.settings.java.configuration.runtimes = runtimes
        end

        return opts
    end,
}
