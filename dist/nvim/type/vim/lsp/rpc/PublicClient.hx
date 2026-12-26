package nvim.type.vim.lsp.rpc;

/**
	 Client RPC object
**/
@:structInit class PublicClient {
	/**
		
		 Indicates if the RPC is closing.
	**/
	@:luaDotMethod
	extern public function is_closing():Bool;

	@:native("notify")
	@:luaDotMethod
	private extern function __notify(method:nvim.type.vim.lsp.protocol.method.clienttoserver.Notification, params:Any):Bool;

	/**
		
		 See [vim.lsp.rpc.notify()]
	**/
	inline public function notify(method:nvim.type.vim.lsp.protocol.method.clienttoserver.Notification, params:Any):Bool {
		final method:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.protocol.method.clienttoserver.Notification> = method;
		return __notify(method, params);
	}

	@:native("request")
	@:luaDotMethod
	private extern function __request(method:nvim.type.vim.lsp.protocol.method.clienttoserver.Request, ?params:lua.Table.AnyTable, callback:(?err:nvim.type.lsp.ResponseError, result:Any, request_id:Int) -> Dynamic, ?notify_reply_callback:(message_id:Int) -> Dynamic):nvim.helper.Multireturn<Bool, Null<Int>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		
		 See [vim.lsp.rpc.request()]
	**/
	inline public function request(method:nvim.type.vim.lsp.protocol.method.clienttoserver.Request, ?params:lua.Table.AnyTable, callback:(?err:nvim.type.lsp.ResponseError, result:Any, request_id:Int) -> Dynamic, ?notify_reply_callback:(message_id:Int) -> Dynamic):nvim.helper.Multireturn.Return2<Bool, Null<Int>> {
		final method:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.protocol.method.clienttoserver.Request> = method;
		final params:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = params;
		return __request(method, params, callback, notify_reply_callback);
	}

	/**
		
		 Terminates the RPC client.
	**/
	@:luaDotMethod
	extern public function terminate():Dynamic;

}