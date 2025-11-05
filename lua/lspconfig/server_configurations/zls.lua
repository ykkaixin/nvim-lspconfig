local util = require 'lspconfig.util'

return {
  default_config = {
    cmd = { 'zls' },
    filetypes = { 'zig', 'zir' },
    root_dir = util.root_pattern('zls.json', '.git'),
    single_file_support = true,
  },
  docs = {
    description = [[
https://github.com/zigtools/zls

Zig Language Server (ZLS) provides language features for Zig programming language.

**Installation:**

1. **From releases** (recommended):
   ```sh
   # Download the latest release for your platform
   # https://github.com/zigtools/zls/releases
   ```

2. **Using package managers:**
   - **macOS**: `brew install zls`
   - **Arch Linux**: `pacman -S zls`
   - **Nix**: `nix-env -i zls`

3. **Build from source:**
   ```sh
   git clone https://github.com/zigtools/zls
   cd zls
   zig build -Doptimize=ReleaseSafe
   # Binary will be in zig-out/bin/zls
   ```

**Prerequisites:**

- Zig compiler must be installed: https://ziglang.org/download/
- ZLS version should match your Zig version (check compatibility matrix)

**Configuration:**

ZLS can be configured using a `zls.json` file in your project root:

```json
{
  "enable_snippets": true,
  "enable_ast_check_diagnostics": true,
  "enable_autofix": true,
  "enable_import_embedfile_argument_completions": true,
  "warn_style": true,
  "highlight_global_var_declarations": true,
  "dangerous_comptime_experiments_do_not_enable": false,
  "skip_std_references": false,
  "zig_exe_path": null,
  "zig_lib_path": null,
  "build_runner_path": null
}
```

**Setup:**

Basic setup:
```lua
require'lspconfig'.zls.setup{}
```

Advanced setup with custom Zig path:
```lua
require'lspconfig'.zls.setup{
  cmd = { '/path/to/zls' },
  settings = {
    zls = {
      zig_exe_path = '/path/to/zig',
      zig_lib_path = '/path/to/zig/lib',
      enable_snippets = true,
      warn_style = true,
    }
  }
}
```

**Features:**

- Semantic syntax highlighting
- Autocompletion
- Go to definition/declaration
- Find references
- Rename symbol
- Document symbols
- Hover information
- Code formatting (using zig fmt)
- Diagnostics
- Inlay hints

**Note:** ZLS works best when you have a `build.zig` file in your project root, but also supports single-file editing.
]],
    default_config = {
      root_dir = [[util.root_pattern("zls.json", ".git") or current_file_dirname]],
    },
  },
}
