package nvim.type.vim.lsp;

extern typedef CompletionResult = haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.CompletionItem>, nvim.type.lsp.CompletionList>;