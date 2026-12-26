package nvim.type.vim.lsp;

@:structInit class CTBufferState {
	/**
		uv.hrtime of the last flush/didChange-notification
	**/
	@:optional
	extern public var last_flush : Null<Float>;

	/**
		snapshot of buffer lines from last didChange
	**/
	extern public var lines : lua.Table<Int, String>;

	extern public var lines_tmp : lua.Table<Int, String>;

	/**
		name of the buffer
	**/
	extern public var name : String;

	/**
		true if buffer updates haven't been sent to clients/servers yet
	**/
	extern public var needs_flush : Bool;

	/**
		List of debounced changes in incremental sync mode
	**/
	extern public var pending_changes : lua.Table<Int, lua.Table.AnyTable>;

	/**
		how many clients are using this group
	**/
	extern public var refs : Int;

	/**
		uv_timer
	**/
	@:optional
	extern public var timer : Null<nvim.type.uv.UvTimerT>;

}