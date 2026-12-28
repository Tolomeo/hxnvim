package nvim.type.vim.lsp.completion;

/**
	 @nodoc
**/
@:structInit class Context {
	/**
		 @nodoc
	**/
	extern public function cancel_pending():Dynamic;

	extern public var cursor : Null<lua.Table.AnyTable>;

	extern public var isIncomplete : Bool;

	extern public var last_request_time : Null<Int>;

	extern public var pending_requests : lua.Table<Int, haxe.Constraints.Function>;

	/**
		 @nodoc
	**/
	extern public function reset():Dynamic;

	/**
		 Handles "completionItem/resolve".
	**/
	extern public var resolve_handler : Null<nvim.type.CompletionResolver>;

}