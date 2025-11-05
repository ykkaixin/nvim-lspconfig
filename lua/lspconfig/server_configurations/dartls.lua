local util = require 'lspconfig.util'

local bin_name = 'dart'

local find_dart_sdk_root_path = function()
  if os.getenv 'FLUTTER_SDK' then
    local flutter_path = os.getenv 'FLUTTER_SDK'
    return util.path.join(flutter_path, 'cache', 'dart-sdk', 'bin', 'dart')
  elseif vim.fn['executable'] 'flutter' == 1 then
    local flutter_path = vim.fn['resolve'](vim.fn['exepath'] 'flutter')
    local flutter_bin = vim.fn['fnamemodify'](flutter_path, ':h')
    return util.path.join(flutter_bin, 'cache', 'dart-sdk', 'bin', 'dart')
  elseif vim.fn['executable'] 'dart' == 1 then
    return vim.fn['resolve'](vim.fn['exepath'] 'dart')
  else
    return ''
  end
end

local analysis_server_snapshot_path = function()
  local dart_sdk_root_path = vim.fn['fnamemodify'](find_dart_sdk_root_path(), ':h')
  local snapshot = util.path.join(dart_sdk_root_path, 'snapshots', 'analysis_server.dart.snapshot')

  if vim.fn['has'] 'win32' == 1 or vim.fn['has'] 'win64' == 1 then
    snapshot = snapshot:gsub('/', '\\')
  end

  return snapshot
end

return {
  default_config = {
    cmd = { bin_name, analysis_server_snapshot_path(), '--lsp' },
    filetypes = { 'dart' },
    root_dir = util.root_pattern 'pubspec.yaml',
    init_options = {
      onlyAnalyzeProjectsWithOpenFiles = true,
      suggestFromUnimportedLibraries = true,
      closingLabels = true,
      outline = true,
      flutterOutline = true,
    },
    settings = {
      dart = {
        completeFunctionCalls = true,
        showTodos = true,
      },
    },
  },
  docs = {
    package_json = 'https://raw.githubusercontent.com/Dart-Code/Dart-Code/master/package.json',
    description = [[
https://github.com/dart-lang/sdk/tree/master/pkg/analysis_server/tool/lsp_spec

Language server for Dart programming language.

**Installation:**

The Dart language server is included with the Dart SDK. Install either:

1. **Dart SDK** (standalone):
   - Download from https://dart.dev/get-dart
   - Or via package managers:
     - macOS: `brew install dart`
     - Linux: `sudo apt install dart` or see https://dart.dev/get-dart
     - Windows: `choco install dart-sdk`

2. **Flutter SDK** (includes Dart):
   - Download from https://flutter.dev/docs/get-started/install
   - The language server will automatically use Flutter's bundled Dart SDK

**Setup:**

The language server will automatically detect your Dart SDK installation. If you have both Flutter and Dart installed, it will prefer Flutter's Dart SDK.

Set the `FLUTTER_SDK` environment variable to explicitly specify a Flutter installation path.

**Configuration:**

The default configuration enables key features:
- Function call completion
- TODO highlighting
- Flutter widget outlines (when using Flutter)
- Closing labels for widgets
- Import suggestions from pub packages

**Example with custom settings:**

```lua
require'lspconfig'.dartls.setup{
  cmd = { "dart", "language-server", "--protocol=lsp" },
  init_options = {
    onlyAnalyzeProjectsWithOpenFiles = true,
    suggestFromUnimportedLibraries = true,
    closingLabels = true,
    outline = true,
    flutterOutline = true,
  },
  settings = {
    dart = {
      completeFunctionCalls = true,
      showTodos = true,
      enableSdkFormatter = true,
    }
  }
}
```

**Note:** This server requires a `pubspec.yaml` file in your project root to activate.
]],
    default_config = {
      root_dir = [[root_pattern("pubspec.yaml")]],
    },
  },
}
