package nvim.type.vim.lsp;

@:structInit class CodeActionResultEntry {
	extern public var context : nvim.type.lsp.HandlerContext;

	@:optional
	extern public var err : Null<nvim.type.lsp.ResponseError>;

	@:optional
	extern public var result : Null<lua.Table<Int, haxe.extern.EitherType<nvim.type.lsp.CodeAction, nvim.type.lsp.Command>>>;

}