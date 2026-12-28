package nvim.type.vim;

@:structInit class SystemState {
	extern public var cmd : lua.Table<Int, String>;

	extern public var done : Null<haxe.extern.EitherType<Bool, String>>;

	/**
		 # `uv_process_t` - Process handle
		
		 > [`uv_handle_t`][] functions also apply.
		
		 Process handles will spawn a new process and allow the user to control it and
		 establish communication channels with it using streams.
	**/
	extern public var handle : Null<nvim.type.uv.UvProcessT>;

	extern public var pid : Null<Int>;

	extern public var result : Null<nvim.type.vim.SystemCompleted>;

	/**
		 # `uv_stream_t` - Stream handle
		
		 > [`uv_handle_t`][] functions also apply.
		
		 Stream handles provide an abstraction of a duplex communication channel.
		 [`uv_stream_t`][] is an abstract type, libuv provides 3 stream implementations
		 in the form of [`uv_tcp_t`][], [`uv_pipe_t`][] and [`uv_tty_t`][].
	**/
	extern public var stderr : Null<nvim.type.uv.UvStreamT>;

	extern public var stderr_data : Null<lua.Table<Int, String>>;

	/**
		 # `uv_stream_t` - Stream handle
		
		 > [`uv_handle_t`][] functions also apply.
		
		 Stream handles provide an abstraction of a duplex communication channel.
		 [`uv_stream_t`][] is an abstract type, libuv provides 3 stream implementations
		 in the form of [`uv_tcp_t`][], [`uv_pipe_t`][] and [`uv_tty_t`][].
	**/
	extern public var stdin : Null<nvim.type.uv.UvStreamT>;

	/**
		 # `uv_stream_t` - Stream handle
		
		 > [`uv_handle_t`][] functions also apply.
		
		 Stream handles provide an abstraction of a duplex communication channel.
		 [`uv_stream_t`][] is an abstract type, libuv provides 3 stream implementations
		 in the form of [`uv_tcp_t`][], [`uv_pipe_t`][] and [`uv_tty_t`][].
	**/
	extern public var stdout : Null<nvim.type.uv.UvStreamT>;

	extern public var stdout_data : Null<lua.Table<Int, String>>;

	extern public var timeout : Null<Int>;

	/**
		 # `uv_timer_t` - Timer handle
		
		 > [`uv_handle_t`][] functions also apply.
		
		 Timer handles are used to schedule callbacks to be called in the future.
	**/
	extern public var timer : Null<nvim.type.uv.UvTimerT>;

}