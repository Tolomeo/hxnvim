package nvim.type.vim.lsp.inline_completion;

@:structInit class ClientState {
	extern public var items : Null<lua.Table<Int, nvim.type.lsp.InlineCompletionItem>>;

}