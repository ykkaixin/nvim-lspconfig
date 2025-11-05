# lspconfig

A [collection of common configurations](doc/server_configurations.md) for Neovim's built-in [language server client](https://neovim.io/doc/user/lsp.html).

This plugin allows for declaratively configuring, launching, and initializing language servers you have installed on your system. 
**Disclaimer: Language server configurations are provided on a best-effort basis and are community-maintained. See [contributions](#contributions).**

`lspconfig` has extensive help documentation, see `:help lspconfig`.

# LSP overview

Neovim supports the Language Server Protocol (LSP), which means it acts as a client to language servers and includes a Lua framework `vim.lsp` for building enhanced LSP tools. LSP facilitates features like:

- go-to-definition
- find-references
- hover
- completion
- rename
- format
- refactor

Neovim provides an interface for all of these features, and the language server client is designed to be highly extensible to allow plugins to integrate language server features which are not yet present in Neovim core such as [**auto**-completion](https://github.com/neovim/nvim-lspconfig/wiki/Autocompletion) (as opposed to manual completion with omnifunc) and [snippet integration](https://github.com/neovim/nvim-lspconfig/wiki/Snippets).

**These features are not implemented in this repo**, but in Neovim core. See `:help lsp` for more details.

## Important Update for Neovim 0.11+

**⚠️ API Change Notice**

If you're using **Neovim 0.11 or later**, the traditional `require('lspconfig')` API is deprecated in favor of the new `vim.lsp.config` API. See `:help lspconfig-nvim-0.11` for details.

**Migration examples:**

```lua
-- Old API (deprecated in Neovim 0.11+, will be removed in lspconfig v3.0.0)
require('lspconfig').pyright.setup{}

-- New API (Neovim 0.11+)
vim.lsp.enable('pyright')
-- Or with configuration:
vim.lsp.config('pyright', {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'setup.py' },
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
      }
    }
  }
})
vim.lsp.enable('pyright')
```

For **Neovim 0.10 and earlier**, continue using the `require('lspconfig')` API as documented below.

**Note:** `tsserver` has been renamed to `ts_ls`. Update your configurations accordingly.

## Install

* Requires [Neovim v0.6.1](https://github.com/neovim/neovim/releases/tag/v0.6.1) or [Nightly](https://github.com/neovim/neovim/releases/tag/nightly). Update Neovim and 'lspconfig' before reporting an issue.

* Install 'lspconfig' like any other Vim plugin, e.g. with [packer.nvim](https://github.com/wbthomason/packer.nvim):

    ```lua
    local use = require('packer').use
    require('packer').startup(function()
      use 'wbthomason/packer.nvim' -- Package manager
      use 'neovim/nvim-lspconfig' -- Collection of configurations for the built-in LSP client
    end)
    ```

## Quickstart

1. Install a language server, e.g. [pyright](doc/server_configurations.md#pyright)

    ```bash
    npm i -g pyright
    ```

2. Add the language server setup to your init.lua.

    **For Neovim 0.11+:**
    ```lua
    vim.lsp.enable('pyright')
    ```

    **For Neovim 0.10 and earlier:**
    ```lua
    require'lspconfig'.pyright.setup{}
    ```

3. Launch neovim, the language server will now be attached and providing diagnostics (see `:LspInfo`)

    ```
    nvim main.py
    ```

4. See [Suggested configuration](#suggested-configuration) for mapping useful functions and enabling omnifunc completion

For a full list of servers, see [server_configurations.md](doc/server_configurations.md) or `:help lspconfig-server-configurations`. This document contains installation instructions and additional, optional, customization suggestions for each language server. For some servers that are not on your system path (e.g., `jdtls`, `elixirls`), you will be required to manually add `cmd` as an entry in the table passed to `setup`. Most language servers can be installed in less than a minute.

## Usage Guide

### Understanding Language Servers

A language server provides IDE-like features through the Language Server Protocol (LSP). Each language typically has one or more language server implementations. For example:
- **Python**: pyright, pylsp, jedi_language_server
- **JavaScript/TypeScript**: ts_ls (formerly tsserver), denols
- **Rust**: rust_analyzer
- **Go**: gopls
- **C/C++**: clangd, ccls

### Basic Usage Pattern

**For Neovim 0.11+:**
1. **Install** the language server executable (usually via npm, pip, cargo, etc.)
2. **Enable** it in your `init.lua` using `vim.lsp.enable('SERVER_NAME')`
3. **Open** a file of the corresponding type
4. **Use** LSP features through keybindings

**For Neovim 0.10 and earlier:**
1. **Install** the language server executable (usually via npm, pip, cargo, etc.)
2. **Configure** it in your `init.lua` using `require'lspconfig'.SERVER_NAME.setup{}`
3. **Open** a file of the corresponding type
4. **Use** LSP features through keybindings

### Common Configuration Options

**For Neovim 0.11+ with `vim.lsp.config()`:**

Configuration is passed to `vim.lsp.config('server_name', { options })`:

- **`cmd`**: Command to launch the server (array)
- **`filetypes`**: Which filetypes trigger the server (array)
- **`root_markers`**: Files/directories that indicate project root (array)
- **`settings`**: Server-specific configuration (table)
- **`init_options`**: Initialization options sent to the server (table)
- **`handlers`**: Custom handlers for LSP methods (table)
- **`capabilities`**: Client capabilities (table)

**Note:** `on_attach` is now handled via the `LspAttach` autocmd event rather than per-server configuration.

**For Neovim 0.10 and earlier with `require('lspconfig').setup{}`:**

Every server's `setup{}` accepts these common options:

- **`on_attach`**: Function called when LSP attaches to a buffer (set up keybindings here)
- **`capabilities`**: Client capabilities (important for autocompletion plugins)
- **`cmd`**: Override the command to launch the server
- **`filetypes`**: Override which filetypes trigger the server
- **`root_dir`**: Function to determine project root
- **`settings`**: Server-specific configuration
- **`init_options`**: Initialization options sent to the server
- **`handlers`**: Custom handlers for LSP methods

## Suggested configuration

'lspconfig' does not map keybindings or enable completion by default. The following example configurations provide suggested keymaps for the most commonly used language server functions.

### For Neovim 0.11+

```lua
-- Global diagnostic mappings
vim.keymap.set('n', '<space>e', vim.diagnostic.open_float)
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
vim.keymap.set('n', ']d', vim.diagnostic.goto_next)
vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist)

-- LSP keybindings - set up on LspAttach event
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    -- Enable completion triggered by <c-x><c-o>
    vim.bo[bufnr].omnifunc = 'v:lua.vim.lsp.omnifunc'

    -- Buffer local mappings
    local opts = { buffer = bufnr }
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
    vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, opts)
    vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, opts)
    vim.keymap.set('n', '<space>wl', function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, opts)
    vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, opts)
    vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set({ 'n', 'v' }, '<space>ca', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', '<space>f', function()
      vim.lsp.buf.format { async = true }
    end, opts)
  end,
})

-- Enable language servers
vim.lsp.enable('pyright')
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('ts_ls')
```

### For Neovim 0.10 and Earlier

Note: **you must pass the defined `on_attach` as an argument to every `setup {}` call** and **the keybindings in `on_attach` only take effect on buffers with an active language server**. 

```lua
-- Mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
local opts = { noremap=true, silent=true }
vim.api.nvim_set_keymap('n', '<space>e', '<cmd>lua vim.diagnostic.open_float()<CR>', opts)
vim.api.nvim_set_keymap('n', '[d', '<cmd>lua vim.diagnostic.goto_prev()<CR>', opts)
vim.api.nvim_set_keymap('n', ']d', '<cmd>lua vim.diagnostic.goto_next()<CR>', opts)
vim.api.nvim_set_keymap('n', '<space>q', '<cmd>lua vim.diagnostic.setloclist()<CR>', opts)
vim.api.nvim_set_keymap('n', '<space>f', '<cmd>lua vim.lsp.buf.formatting()<CR>', opts)

-- Use an on_attach function to only map the following keys
-- after the language server attaches to the current buffer
local on_attach = function(client, bufnr)
  -- Enable completion triggered by <c-x><c-o>
  vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')

  -- Mappings.
  -- See `:help vim.lsp.*` for documentation on any of the below functions
  vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<CR>', opts)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gd', '<cmd>lua vim.lsp.buf.definition()<CR>', opts)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', 'K', '<cmd>lua vim.lsp.buf.hover()<CR>', opts)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<CR>', opts)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', '<C-k>', '<cmd>lua vim.lsp.buf.signature_help()<CR>', opts)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', '<space>wa', '<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>', opts)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', '<space>wr', '<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>', opts)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', '<space>wl', '<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>', opts)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', '<space>D', '<cmd>lua vim.lsp.buf.type_definition()<CR>', opts)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', '<space>rn', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', '<space>ca', '<cmd>lua vim.lsp.buf.code_action()<CR>', opts)
  vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>', opts)
end

-- Use a loop to conveniently call 'setup' on multiple servers and
-- map buffer local keybindings when the language server attaches
local servers = { 'pyright', 'rust_analyzer', 'ts_ls' }
for _, lsp in pairs(servers) do
  require('lspconfig')[lsp].setup {
    on_attach = on_attach,
    flags = {
      -- This will be the default in neovim 0.7+
      debounce_text_changes = 150,
    }
  }
end
```

Manual, triggered completion is provided by neovim's built-in omnifunc. For **auto**completion, a general purpose [autocompletion plugin](https://github.com/neovim/nvim-lspconfig/wiki/Autocompletion) is required.

## Advanced Configuration Examples

### Example 1: Multiple language servers with shared config

```lua
-- Shared configuration for multiple servers
local servers = { 'pyright', 'rust_analyzer', 'ts_ls', 'gopls' }
local on_attach = function(client, bufnr)
  -- Your keybindings here
end

for _, lsp in ipairs(servers) do
  require('lspconfig')[lsp].setup {
    on_attach = on_attach,
    flags = { debounce_text_changes = 150 }
  }
end
```

### Example 2: Server-specific custom settings

```lua
-- Python with custom settings
require'lspconfig'.pyright.setup{
  on_attach = on_attach,
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "strict",
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "workspace",
      }
    }
  }
}

-- Rust with custom settings
require'lspconfig'.rust_analyzer.setup{
  on_attach = on_attach,
  settings = {
    ["rust-analyzer"] = {
      cargo = {
        allFeatures = true,
      },
      checkOnSave = {
        command = "clippy",
      },
    }
  }
}
```

### Example 3: Custom root directory detection

```lua
local util = require 'lspconfig.util'

require'lspconfig'.gopls.setup{
  root_dir = function(fname)
    -- Try to find go.mod first, then fall back to .git
    return util.root_pattern('go.mod', '.git')(fname) or util.path.dirname(fname)
  end,
}
```

### Example 4: Conditional server setup

```lua
-- Only set up ts_ls if deno is not in use
local function use_deno()
  return vim.fn.filereadable('deno.json') == 1 or vim.fn.filereadable('deno.jsonc') == 1
end

if use_deno() then
  require'lspconfig'.denols.setup{ on_attach = on_attach }
else
  require'lspconfig'.ts_ls.setup{ on_attach = on_attach }
end
```

### Example 5: Autostart control

```lua
-- Prevent autostart, only start with :LspStart
require'lspconfig'.gopls.setup{
  autostart = false,
  on_attach = on_attach,
}
```

### Example 6: Server with custom command path

```lua
-- Use a specific path for the language server
require'lspconfig'.clangd.setup{
  cmd = { "/usr/local/bin/clangd", "--background-index" },
  on_attach = on_attach,
}
``` 

## Migration Guide: Moving to Neovim 0.11+

If you're upgrading to Neovim 0.11 or later, you should migrate to the new `vim.lsp.config` API to avoid deprecation warnings.

### Key Changes

1. **`require('lspconfig').SERVER.setup{}` → `vim.lsp.enable('SERVER')`**
2. **`tsserver` → `ts_ls`** (server renamed)
3. **Configuration is now registered via `vim.lsp.config()`**

### Migration Examples

#### Simple Setup (No Custom Configuration)

**Before (Neovim 0.10 and earlier):**
```lua
require('lspconfig').pyright.setup{}
require('lspconfig').rust_analyzer.setup{}
require('lspconfig').tsserver.setup{}
```

**After (Neovim 0.11+):**
```lua
vim.lsp.enable('pyright')
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('ts_ls')  -- Note: tsserver renamed to ts_ls
```

#### Setup with on_attach and Custom Settings

**Before (Neovim 0.10 and earlier):**
```lua
local on_attach = function(client, bufnr)
  -- Your keybindings
  vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = bufnr })
end

require('lspconfig').pyright.setup{
  on_attach = on_attach,
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "strict"
      }
    }
  }
}
```

**After (Neovim 0.11+):**
```lua
-- Set up on_attach globally or per-server
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    -- Your keybindings
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = bufnr })
  end,
})

-- Configure the server
vim.lsp.config('pyright', {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'setup.py', '.git' },
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "strict"
      }
    }
  }
})

-- Enable the server
vim.lsp.enable('pyright')
```

#### Multiple Servers with Shared Configuration

**Before (Neovim 0.10 and earlier):**
```lua
local on_attach = function(client, bufnr)
  -- Shared keybindings
end

local servers = { 'pyright', 'rust_analyzer', 'ts_ls', 'gopls' }
for _, lsp in ipairs(servers) do
  require('lspconfig')[lsp].setup{
    on_attach = on_attach,
  }
end
```

**After (Neovim 0.11+):**
```lua
-- Set up shared on_attach via LspAttach autocmd (shown above)

-- Enable all servers (use default configs from lspconfig)
local servers = { 'pyright', 'rust_analyzer', 'ts_ls', 'gopls' }
for _, lsp in ipairs(servers) do
  vim.lsp.enable(lsp)
end
```

### Checking Your Neovim Version

To check which API you should use:

```lua
if vim.fn.has('nvim-0.11') == 1 then
  -- Use new API: vim.lsp.enable(), vim.lsp.config()
  print("Using Neovim 0.11+ API")
else
  -- Use old API: require('lspconfig')
  print("Using legacy lspconfig API")
end
```

### Backward Compatibility

The old `require('lspconfig')` API will continue to work in Neovim 0.11 but will show deprecation warnings. It will be completely removed in **nvim-lspconfig v3.0.0**.

For maximum compatibility across Neovim versions, consider:

```lua
-- Check version and use appropriate API
if vim.fn.has('nvim-0.11') == 1 then
  -- New API
  vim.lsp.enable('pyright')
else
  -- Old API
  require('lspconfig').pyright.setup{}
end
```

## Debugging

If you have an issue with 'lspconfig', the first step is to reproduce with a [minimal configuration](https://github.com/neovim/nvim-lspconfig/blob/master/test/minimal_init.lua).

The most common reasons a language server does not start or attach are:

1. The language server is not installed. 'lspconfig' does not install language servers for you. You should be able to run the `cmd` defined in each server's lua module from the command line and see that the language server starts. If the `cmd` is an executable name instead of an absolute path to the executable, ensure it is on your path.

2. Missing filetype plugins. Certain languages are not detecting by vim/neovim because they have not yet been added to the filetype detection system. Ensure `:set ft?` shows the filetype and not an empty value.

3. Not triggering root detection. **Some** language servers will only start if it is opened in a directory, or child directory, containing a file which signals the *root* of the project. Most of the time, this is a `.git` folder, but each server defines the root config in the lua file. See [server_configurations.md](doc/server_configurations.md) or the source for the list of root directories.

4. You must pass `on_attach` and `capabilities` for **each** `setup {}` if you want these to take effect. 

5. **Do not call `setup {}` twice for the same server**. The second call to `setup {}` will overwrite the first.

Before reporting a bug, check your logs and the output of `:LspInfo`. Add the following to your init.vim to enable logging:

```lua
vim.lsp.set_log_level("debug")
```

Attempt to run the language server, and open the log with:

```
:lua vim.cmd('e'..vim.lsp.get_log_path())
```
Most of the time, the reason for failure is present in the logs.

## Built-in commands

* `:LspInfo` shows the status of active and configured language servers.

The following support tab-completion for all arguments:

* `:LspStart <config_name>` Start the requested server name. Will only successfully start if the command detects a root directory matching the current config. Pass `autostart = false` to your `.setup{}` call for a language server if you would like to launch clients solely with this command. Defaults to all servers matching current buffer filetype.
* `:LspStop <client_id>` Defaults to stopping all buffer clients.
* `:LspRestart <client_id>` Defaults to restarting all buffer clients.

## The wiki

Please see the [wiki](https://github.com/neovim/nvim-lspconfig/wiki) for additional topics, including:

* [Snippets support](https://github.com/neovim/nvim-lspconfig/wiki/Snippets)
* [Project local settings](https://github.com/neovim/nvim-lspconfig/wiki/Project-local-settings)
* [Recommended plugins for enhanced language server features](https://github.com/neovim/nvim-lspconfig/wiki/Language-specific-plugins)

## Contributions

If you are missing a language server on the list in [server_configurations.md](doc/server_configurations.md), contributing
a new configuration for it would be appreciated. You can follow these steps:

1. Read [CONTRIBUTING.md](CONTRIBUTING.md).

2. Create a new file at `lua/lspconfig/server_configurations/SERVER_NAME.lua`.

    - Copy an [existing config](https://github.com/neovim/nvim-lspconfig/blob/master/lua/lspconfig/server_configurations/)
      to get started. Most configs are simple. For an extensive example see
      [texlab.lua](https://github.com/neovim/nvim-lspconfig/blob/master/lua/lspconfig/server_configurations/texlab.lua).

3. Ask questions on our [Discourse](https://neovim.discourse.group/c/7-category/7) or in the [Neovim Gitter](https://gitter.im/neovim/neovim).

You can also help out by testing [PRs with the `needs-testing`](https://github.com/neovim/nvim-lspconfig/issues?q=is%3Apr+is%3Aopen+label%3Aneeds-testing) label) that affect language servers you use regularly.
