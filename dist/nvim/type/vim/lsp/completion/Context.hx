package nvim.type.vim.lsp.completion;

/**
	 @nodoc
**/
@:structInit class Context {
	@:native("cancel_pending")
	private extern function __cancel_pending(self:nvim.type.vim.lsp.completion.Context):Dynamic;

	/**
		 @nodoc
	**/
	inline public function cancel_pending(self:nvim.type.vim.lsp.completion.Context):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.completion.Context> = self;
		return __cancel_pending(self);
	}

	@:optional
	extern public var cursor : Null<lua.Table.AnyTable>;

	extern public var isIncomplete : Bool;

	@:optional
	extern public var last_request_time : Null<Int>;

	extern public var pending_requests : lua.Table<Int, haxe.Constraints.Function>;

	@:native("reset")
	private extern function __reset(self:nvim.type.vim.lsp.completion.Context):Dynamic;

	/**
		 @nodoc
	**/
	inline public function reset(self:nvim.type.vim.lsp.completion.Context):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.completion.Context> = self;
		return __reset(self);
	}

	/**
		 Handles "completionItem/resolve".
	**/
	@:optional
	extern public var resolve_handler : Null<nvim.type.CompletionResolver>;

}