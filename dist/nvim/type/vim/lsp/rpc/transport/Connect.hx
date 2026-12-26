package nvim.type.vim.lsp.rpc.transport;

@:structInit class Connect {
	extern public var closing : Bool;

	/**
		 Connect returns a PublicClient synchronously so the caller
		 can immediately send messages before the connection is established
		 -> Need to buffer them until that happens
	**/
	extern public var connected : Bool;

	/**
		 # `uv_pipe_t` - Pipe handle
		
		 > [`uv_handle_t`][] and [`uv_stream_t`][] functions also apply.
		
		 Pipe handles provide an abstraction over local domain sockets on Unix and named pipes on Windows.
		
		 ```lua
		 local pipe = uv.new_pipe(false)
		
		 pipe:bind('/tmp/sock.test')
		
		 pipe:listen(128, function()
		   local client = uv.new_pipe(false)
		   pipe:accept(client)
		   client:write("hello!\n")
		   client:close()
		 end)
		 ```
	**/
	@:optional
	extern public var handle : Null<haxe.extern.EitherType<nvim.type.uv.UvPipeT, nvim.type.uv.UvTcpT>>;

	@:native("is_closing")
	@:luaDotMethod
	private extern function __is_closing(self:nvim.type.vim.lsp.rpc.Transport):Bool;

	inline public function is_closing(self:nvim.type.vim.lsp.rpc.Transport):Bool {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.rpc.Transport> = self;
		return __is_closing(self);
	}

	extern public var msgbuf : nvim.type.vim.Ringbuf;

	@:luaDotMethod
	@:native("new")
	extern public function new_():nvim.type.vim.lsp.rpc.transport.Connect;

	@:optional
	extern public var on_exit : Null<(code:Int, signal:Int) -> Dynamic>;

	@:native("terminate")
	@:luaDotMethod
	private extern function __terminate(self:nvim.type.vim.lsp.rpc.Transport):Dynamic;

	inline public function terminate(self:nvim.type.vim.lsp.rpc.Transport):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.rpc.Transport> = self;
		return __terminate(self);
	}

	@:native("write")
	@:luaDotMethod
	private extern function __write(self:nvim.type.vim.lsp.rpc.Transport, msg:String):Dynamic;

	inline public function write(self:nvim.type.vim.lsp.rpc.Transport, msg:String):Dynamic {
		final self:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.rpc.Transport> = self;
		return __write(self, msg);
	}

}