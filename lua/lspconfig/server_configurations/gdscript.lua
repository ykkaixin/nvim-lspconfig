local util = require 'lspconfig.util'

return {
  default_config = {
    cmd = { 'nc', 'localhost', '6008' },
    filetypes = { 'gd', 'gdscript', 'gdscript3' },
    root_dir = util.root_pattern('project.godot', '.git'),
  },
  docs = {
    description = [[
https://github.com/godotengine/godot

Language server for GDScript, the scripting language used by Godot Engine.

**Installation:**

The GDScript language server is built into Godot Engine (version 3.2+). No separate installation is required.

1. Download and install Godot Engine from https://godotengine.org/download
2. Godot 3.2+ includes the language server by default

**Setup:**

The language server runs inside the Godot editor and communicates via a local network connection.

**Steps to enable:**

1. **Start Godot Editor** and open your project
2. **Enable the language server** in Godot:
   - Go to: `Editor → Editor Settings → Network → Language Server`
   - Check "Enable Language Server"
   - Note the port (default: 6008)
   - Optionally enable "Use Thread" for better performance

3. **Configure nvim-lspconfig**:

```lua
require'lspconfig'.gdscript.setup{}
```

**Important Notes:**

- The Godot editor **must be running** for the language server to work
- By default, the server listens on `localhost:6008`
- The `project.godot` file must be present in your project root
- Requires `netcat` (`nc`) to be installed on your system

**Custom port configuration:**

```lua
require'lspconfig'.gdscript.setup{
  cmd = { 'nc', 'localhost', '6005' },  -- Custom port
}
```

**Troubleshooting:**

- Ensure Godot editor is running with your project open
- Verify the language server is enabled in Godot settings
- Check that the port matches between Godot and your nvim config
- On Windows, you may need to install `netcat` separately or use `ncat` from nmap

**Alternative connection methods:**

For better integration, consider using Godot's headless mode or TCP connections with custom commands.

**Supported Godot versions:**
- Godot 3.2+: Built-in LSP support
- Godot 4.0+: Enhanced LSP support with additional features
]],
    default_config = {
      root_dir = [[util.root_pattern("project.godot", ".git")]],
    },
  },
}
