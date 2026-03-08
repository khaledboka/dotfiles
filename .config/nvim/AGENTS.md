# Agent Guidelines for Neovim Configuration

## Commands
- **Format**: `stylua .` (4 spaces, 80 column width)
- **Lint**: No dedicated linter configured
- **Test**: No test framework - manual testing only
- **Single test**: N/A - no automated tests

## Code Style
- **Language**: Lua 5.1+ with Neovim API
- **Formatting**: stylua (spaces=4, column_width=80)
- **Imports**: Use `local var = require("module")` at top of files
- **Naming**: snake_case for variables/functions, PascalCase for modules
- **Types**: Basic Lua typing, no strict type checking
- **Error handling**: Use `pcall()` for potentially failing operations
- **Structure**: Table-based plugin configurations, functional programming
- **Comments**: Minimal comments, focus on self-documenting code
- **File organization**: `lua/config/` for core config, `lua/plugins/` for plugin specs

## Conventions
- Plugin configs return tables with plugin specs
- Use LazyVim extras for language support
- Prefer functional options over imperative config
- Keep files under 200 lines when possible
- Use vim.opt for Neovim options, vim.g for global variables