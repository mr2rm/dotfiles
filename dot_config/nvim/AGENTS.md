# AGENTS.md

## What This Is

A personal Neovim configuration based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) and [LazyVim](https://github.com/lazyvim/lazyvim) extended into a modular multi-file setup. Plugin management is handled by [lazy.nvim](https://github.com/folke/lazy.nvim).

## Key Commands (inside Neovim)

- `:Lazy` — view/update plugin status
- `:Mason` — manage LSP servers, formatters, linters
- `:checkhealth` — diagnose issues
- `:ConformInfo` — check active formatters for current buffer
- `<leader>cf` — manually trigger formatting

## Architecture

### Entry Point

`init.lua` — loads globals, sets core options/keymaps, bootstraps lazy.nvim, then imports all plugin modules.

### Module Structure

```
lua/
  globals/
    init.lua        -- requires keymaps and options
    keymaps.lua     -- leader key (<Space>), global keymaps
    options.lua     -- vim.opt settings, spell check, indentation, fold settings
  plugins/
    init.lua        -- base plugins (e.g. plenary)
    ai/             -- avante.nvim, copilot-cmp, mcphub
    coding/         -- snippets (luasnip), completion (nvim-cmp), mini, autopairs, neogen
    dap/            -- nvim-dap debug adapter
    editor/         -- harpoon, nvim-tree, ufo (folding), overseer, telescope, trouble, which-key
    formatting/     -- conform.nvim (stylua, ruff, prettier, eslint, clang-format)
    linting/        -- nvim-lint (eslint, markdownlint, hadolint)
    lsp/            -- nvim-lspconfig + mason, nvim-jdtls for Java
    misc/           -- vim-be-good
    test/           -- neotest
    treesitter/     -- nvim-treesitter, nvim-ts-autotag
    ui/             -- dressing, lualine, noice, snacks, tokyonight
    utils/          -- gitsigns, markdown-preview, neogit, venv-selector, vim-rzip
  utils/
    init.lua        -- shared helpers (lsp_mapping, is_yarn_pnp, etc.)
  kickstart/
    health.lua      -- :checkhealth handler
  overseer/
    template/
      scripts.lua   -- custom task runner templates
```

Each file under `lua/plugins/**` returns a lazy.nvim plugin spec (or a list of specs). All plugin directories are imported in `init.lua` via `{ import = 'plugins.X' }`.

## Formatting

- **Lua**: `stylua` (configured in `.stylua.toml`: 160 col width, 2-space indent, single quotes)
- **Python**: `ruff_organize_imports` + `ruff_format`
- **JS/TS**: `prettier` + `eslint`
- **Markdown**: `prettier`
- Format-on-save is enabled for all supported filetypes. Manual format: `<leader>cf`
- Yarn PnP projects are detected automatically (`utils.is_yarn_pnp()`); eslint is invoked via `yarn exec eslint` in that case.

## Adding Plugins

Create a new `.lua` file in the appropriate `lua/plugins/<category>/` directory returning a lazy.nvim spec. It will be auto-imported if its parent directory is already listed in `init.lua`. For a new category, add `{ import = 'plugins.newcategory' }` to the `require('lazy').setup(...)` call in `init.lua`.

## LSP

Servers are managed by Mason. Configuration lives in `lua/plugins/lsp/nvim-lspconfig.lua`. LSP keymaps are registered on `LspAttach` using `which-key` and `telescope.builtin`. Java uses a separate `nvim-jdtls` config.
