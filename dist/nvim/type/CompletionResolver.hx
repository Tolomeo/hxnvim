package nvim.type;

/**
	 Handles the LSP "completionItem/resolve"
	
	 @nodoc
**/
@:structInit class CompletionResolver {
	/**
		Buffer number for which the resolution is triggered
	**/
	extern public var bufnr : Null<Int>;

	/**
		 @nodoc
		
		 Cancels any pending requests.
	**/
	extern public function cancel_pending_requests():Dynamic;

	/**
		 @nodoc
		
		 Cleans up the timer and cancels any ongoing requests.
	**/
	extern public function cleanup():Dynamic;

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
	private extern function __is_valid():nvim.helper.Multireturn<Bool, lua.Table.AnyTable, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 @nodoc
		
		 Checks if the completionItem/resolve request is valid by ensuring the buffer
		 and word are valid.
		
		@*return* `Validity` — of the request and the completion info
	**/
	inline public function is_valid():nvim.helper.Multireturn.Return2<Bool, lua.Table.AnyTable> {
		return __is_valid();
	}

	/**
		Last request timestamp
	**/
	extern public var last_request_time : Null<Int>;

	/**
		 @nodoc
		
		 Creates a new instance of `resolve_completion_item`.
	**/
	@:luaDotMethod
	@:native("new")
	extern public function new_():nvim.type.CompletionResolver;

	@:native("request")
	private extern function __request(bufnr:Int, param:lua.Table.AnyTable, selected_word:String):Dynamic;

	/**
		 @nodoc
		
		 Invokes and handles "completionItem/resolve".
		
		@*param* `bufnr` — The buffer number where the request is triggered
		
		@*param* `param` — The parameters for the LSP request
		
		@*param* `selected_word` — The word being completed
	**/
	inline public function request(bufnr:Int, param:lua.Table.AnyTable, selected_word:String):Dynamic {
		final param:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = param;
		return __request(bufnr, param, selected_word);
	}

	/**
		Timer used for debouncing
	**/
	extern public var timer : Null<nvim.type.uv.UvTimerT>;

	/**
		Word being completed
	**/
	extern public var word : Null<String>;

}