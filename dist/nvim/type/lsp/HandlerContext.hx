package nvim.type.lsp;

@:structInit class HandlerContext {
	@:optional
	extern public var bufnr : Null<Int>;

	extern public var client_id : Int;

	/**
		 LSP Message (direction: clientToServer).
	**/
	extern public var method : nvim.type.vim.lsp.protocol.Method;

	@:optional
	extern public var params : Null<Any>;

	@:optional
	extern public var request_id : Null<Int>;

	@:optional
	extern public var version : Null<Int>;

}