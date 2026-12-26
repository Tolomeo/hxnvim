package nvim.type.vim.lsp.on_type_formatting;

extern typedef BufTriggers = lua.Table<String, lua.Table<Int, nvim.type.vim.lsp.Client>>;