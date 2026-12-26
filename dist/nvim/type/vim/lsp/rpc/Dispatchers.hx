package nvim.type.vim.lsp.rpc;

/**
	 Dispatchers for LSP message types.
**/
@:structInit class Dispatchers {
	@:native("notification")
	@:luaDotMethod
	private extern function __notification(method:nvim.type.vim.lsp.protocol.method.ServerToClient, params:lua.Table.AnyTable):Dynamic;

	/**
		 @inlinedoc
	**/
	inline public function notification(method:nvim.type.vim.lsp.protocol.method.ServerToClient, params:lua.Table.AnyTable):Dynamic {
		final method:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.protocol.method.ServerToClient> = method;
		final params:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = params;
		return __notification(method, params);
	}

	@:luaDotMethod
	extern public function on_error(code:Int, err:Any):Dynamic;

	@:luaDotMethod
	extern public function on_exit(code:Int, signal:Int):Dynamic;

	@:native("server_request")
	@:luaDotMethod
	private extern function __server_request(method:nvim.type.vim.lsp.protocol.method.ServerToClient, params:lua.Table.AnyTable):nvim.helper.Multireturn<Null<Any>, Null<nvim.type.lsp.ResponseError>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	inline public function server_request(method:nvim.type.vim.lsp.protocol.method.ServerToClient, params:lua.Table.AnyTable):nvim.helper.Multireturn.Return2<Null<Any>, Null<nvim.type.lsp.ResponseError>> {
		final method:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.protocol.method.ServerToClient> = method;
		final params:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = params;
		return __server_request(method, params);
	}

}