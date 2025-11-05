local util = require 'lspconfig.util'

return {
  default_config = {
    cmd = { 'sourcekit-lsp' },
    filetypes = { 'swift', 'c', 'cpp', 'objective-c', 'objective-cpp' },
    root_dir = util.root_pattern('Package.swift', '.git'),
  },
  docs = {
    description = [[
https://github.com/apple/sourcekit-lsp

Apple's official language server for Swift and C-family languages (C, C++, Objective-C).

**Installation:**

SourceKit-LSP is included with Swift toolchains.

1. **macOS** (with Xcode):
   - Install Xcode from the App Store
   - `sourcekit-lsp` is located at:
     `/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/sourcekit-lsp`
   - Usually available in PATH when Xcode Command Line Tools are installed:
     ```sh
     xcode-select --install
     ```

2. **macOS/Linux** (Swift toolchain):
   - Download Swift from https://swift.org/download/
   - SourceKit-LSP is included in the toolchain at `swift-toolchain/usr/bin/sourcekit-lsp`
   - Add to PATH or configure full path in nvim

3. **Building from source:**
   ```sh
   git clone https://github.com/apple/sourcekit-lsp.git
   cd sourcekit-lsp
   swift build
   # Binary will be in .build/debug/sourcekit-lsp
   ```

**Setup:**

Basic setup (requires `sourcekit-lsp` in PATH):
```lua
require'lspconfig'.sourcekit.setup{}
```

Setup with custom path:
```lua
require'lspconfig'.sourcekit.setup{
  cmd = {
    '/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/sourcekit-lsp'
  },
}
```

**Project structure:**

SourceKit-LSP works best with Swift Package Manager projects:

```
MyProject/
├── Package.swift          # Swift Package Manager manifest
├── Sources/
│   └── MyLibrary/
│       └── MyLibrary.swift
└── Tests/
    └── MyLibraryTests/
```

**Configuration for different project types:**

**Swift Package Manager (SPM):**
```lua
require'lspconfig'.sourcekit.setup{
  root_dir = require'lspconfig.util'.root_pattern('Package.swift', '.git'),
}
```

**Xcode projects:**
For Xcode projects, you may need to generate a `compile_commands.json`:
```sh
xcodebuild -project MyApp.xcodeproj -scheme MyApp -destination 'generic/platform=iOS' \
  clean build | xcpretty -r json-compilation-database --output compile_commands.json
```

**Features:**

- Code completion
- Jump to definition
- Find references
- Hover documentation
- Diagnostics (errors and warnings)
- Code actions and refactoring
- Symbol search
- Syntax highlighting

**Platform support:**
- **macOS**: Full support
- **Linux**: Swift support (C-family support may vary)
- **Windows**: Limited (experimental)

**Note:** For optimal Swift experience, ensure you have a `Package.swift` file and run `swift build` at least once to generate build artifacts.
]],
    default_config = {
      root_dir = [[root_pattern("Package.swift", ".git")]],
    },
  },
}
