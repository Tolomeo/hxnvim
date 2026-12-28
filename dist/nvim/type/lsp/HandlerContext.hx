package nvim.type.lsp;

@:structInit class HandlerContext {
	extern public var bufnr : Null<Int>;

	extern public var client_id : Int;

	/**
		 LSP Message (direction: clientToServer).
	**/
	extern public var method : nvim.type.vim.lsp.protocol.Method;

	extern public var params : Null<Any>;

	extern public var request_id : Null<Int>;

	extern public var version : Null<Int>;

}