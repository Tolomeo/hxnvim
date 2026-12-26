package nvim.type.vim.pack.lsp;

extern typedef CodeActionContext = {
	var diagnostics : lua.Table.AnyTable;
	@:optional
	var only : Null<lua.Table.AnyTable>;
	@:optional
	var triggerKind : Null<Int>;
};