local util = require 'lspconfig.util'

return {
  default_config = {
    cmd = { 'sqls' },
    filetypes = { 'sql', 'mysql' },
    root_dir = util.root_pattern 'config.yml',
    single_file_support = true,
    settings = {},
  },
  docs = {
    description = [[
https://github.com/lighttiger2505/sqls

SQL language server written in Go.

**Installation:**

1. **Using Go** (requires Go 1.16+):
   ```sh
   go install github.com/lighttiger2505/sqls@latest
   ```

2. **From source:**
   ```sh
   git clone https://github.com/lighttiger2505/sqls
   cd sqls
   go build
   ```

3. **Pre-built binaries:**
   Download from https://github.com/lighttiger2505/sqls/releases

**Configuration:**

sqls requires a configuration file to specify database connections. Create a `config.yml` in your project root:

**Example config.yml:**

```yaml
# Database connections
connections:
  - alias: mydb
    driver: mysql
    dataSourceName: user:password@tcp(localhost:3306)/dbname

  - alias: postgres_db
    driver: postgresql
    dataSourceName: host=localhost port=5432 user=postgres password=secret dbname=mydb sslmode=disable

  - alias: sqlite_db
    driver: sqlite3
    dataSourceName: /path/to/database.db
```

**Supported database drivers:**
- MySQL (`mysql`)
- PostgreSQL (`postgresql`)
- SQLite3 (`sqlite3`)
- MS SQL Server (`mssql`)

**Basic setup:**

```lua
require'lspconfig'.sqls.setup{}
```

**Setup with custom config location:**

```lua
require'lspconfig'.sqls.setup{
  cmd = {"sqls", "-config", "/path/to/config.yml"},
  on_attach = function(client, bufnr)
    -- Optional: Set up buffer-local keymaps, etc.
  end,
}
```

**Features:**

- Auto-completion for SQL keywords, table names, and column names
- Hover information for table and column definitions
- Go to definition for tables
- Database schema caching for better performance
- Support for multiple database connections
- Execute SQL queries (via custom commands)

**Usage tips:**

1. **Single file support**: Works without `config.yml` for basic SQL syntax highlighting
2. **Database switching**: Use `:SwitchDatabase` command to change active connection (if configured)
3. **Schema refresh**: Restart LSP to refresh database schema cache
4. **Security**: Store sensitive credentials using environment variables in config.yml:
   ```yaml
   connections:
     - alias: mydb
       driver: mysql
       dataSourceName: ${DB_USER}:${DB_PASSWORD}@tcp(localhost:3306)/dbname
   ```

**Note:** This server provides IDE-like features when connected to a live database, but also works in standalone mode for SQL syntax support.
]],
  },
}
