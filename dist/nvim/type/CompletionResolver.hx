package nvim.type;

/**
	 Handles the LSP "completionItem/resolve"
	
	 @nodoc
**/
@:structInit class CompletionResolver {
	/**
		Buffer number for which the resolution is triggered
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	@:native("cancel_pending_requests")
	private extern function __cancel_pending_requests(self:nvim.type.CompletionResolver):Dynamic;

	/**
		 @nodoc
		
		 Cancels any pending requests.
	**/
	inline public function cancel_pending_requests(self:nvim.type.CompletionResolver):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.CompletionResolver> = self;
		return __cancel_pending_requests(self);
	}

	@:native("cleanup")
	private extern function __cleanup(self:nvim.type.CompletionResolver):Dynamic;

	/**
		 @nodoc
		
		 Cleans up the timer and cancels any ongoing requests.
	**/
	inline public function cleanup(self:nvim.type.CompletionResolver):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.CompletionResolver> = self;
		return __cleanup(self);
	}

	/**
		Last request timestamp
	**/
	@:luaDotMethod
	extern public function doc_compute_new_average(sample:Int):Int;

	/**
		Last request timestamp
	**/
	extern public var doc_rtt_ms : Int;

	@:native("is_valid")
	private extern function __is_valid(self:nvim.type.CompletionResolver):nvim.helper.Multireturn<Bool, lua.Table.AnyTable, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 @nodoc
		
		 Checks if the completionItem/resolve request is valid by ensuring the buffer
		 and word are valid.
		
		@*return* `Validity` — of the request and the completion info
	**/
	inline public function is_valid(self:nvim.type.CompletionResolver):nvim.helper.Multireturn.Return2<Bool, lua.Table.AnyTable> {
		final self:nvim.helper.Native.LuaObject<nvim.type.CompletionResolver> = self;
		return __is_valid(self);
	}

	/**
		Last request timestamp
	**/
	@:optional
	extern public var last_request_time : Null<Int>;

	/**
		 @nodoc
		
		 Creates a new instance of `resolve_completion_item`.
	**/
	@:luaDotMethod
	@:native("new")
	extern public function new_():nvim.type.CompletionResolver;

	@:native("request")
	private extern function __request(self:nvim.type.CompletionResolver, bufnr:Int, param:lua.Table.AnyTable, selected_word:String):Dynamic;

	/**
		 @nodoc
		
		 Invokes and handles "completionItem/resolve".
		
		@*param* `bufnr` — The buffer number where the request is triggered
		
		@*param* `param` — The parameters for the LSP request
		
		@*param* `selected_word` — The word being completed
	**/
	inline public function request(self:nvim.type.CompletionResolver, bufnr:Int, param:lua.Table.AnyTable, selected_word:String):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.CompletionResolver> = self;
		final param:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = param;
		return __request(self, bufnr, param, selected_word);
	}

	/**
		Timer used for debouncing
	**/
	@:optional
	extern public var timer : Null<nvim.type.uv.UvTimerT>;

	/**
		Word being completed
	**/
	@:optional
	extern public var word : Null<String>;

}