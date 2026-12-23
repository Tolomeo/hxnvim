package nvim.vim.lsp;

@:native("vim.lsp.rpc") extern class Rpc {
	/**
		 @nodoc
	**/
	static var client_errors : haxe.extern.EitherType<lua.Table<Int, String>, lua.Table<String, Int>>;

	/**
		 Create a LSP RPC client factory that connects to either:
		
		  - a named pipe (windows)
		  - a domain socket (unix)
		  - a host and port via TCP
		
		 Return a function that can be passed to the `cmd` field for
		 |vim.lsp.start()|.
		
		@*param* `host_or_path` — host to connect to or path to a pipe/domain socket
		
		@*param* `port` — TCP port to connect to. If absent the first argument must be a pipe
	**/
	static function connect(host_or_path:String, ?port:Int):(dispatchers:nvim.type.vim.lsp.rpc.Dispatchers) -> nvim.type.vim.lsp.rpc.PublicClient;

	static private function create_read_loop(handle_body:(body:String) -> Dynamic, ?on_exit:() -> Dynamic, ?on_error:(err:Any, errkind:nvim.type.vim.lsp.rpc.ClientErrors) -> Dynamic):(err:Any, chunk:Any) -> Dynamic;

	@:native("format_rpc_error")
	private static function __format_rpc_error(err:lua.Table.AnyTable):String;

	/**
		 Constructs an error message from an LSP error object.
		
		@*param* `err` — The error object
		
		@*return* `error_message` — The formatted error message
	**/
	inline static function format_rpc_error(err:lua.Table.AnyTable):String {
		final err:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = err;
		return __format_rpc_error(err);
	}

	/**
		 Creates an RPC response table `error` to be sent to the LSP response.
		
		@*param* `code` — RPC error code defined, see `vim.lsp.protocol.ErrorCodes`
		
		@*param* `message` — arbitrary message to send to server
		
		@*param* `data` — arbitrary data to send to server
		
		
		See: [lsp.ErrorCodes](file:///usr/local/share/nvim/runtime/lua/vim/lsp/_meta/protocol.lua#5225#10) See `vim.lsp.protocol.ErrorCodes`
	**/
	static function rpc_response_error(code:Int, ?message:String, ?data:Any):nvim.type.lsp.ResponseError;

	@:native("start")
	private static function __start(cmd:lua.Table<Int, String>, ?dispatchers:nvim.type.vim.lsp.rpc.Dispatchers, ?extra_spawn_params:nvim.type.vim.lsp.rpc.ExtraSpawnParams):nvim.type.vim.lsp.rpc.PublicClient;

	/**
		 Starts an LSP server process and create an LSP RPC client object to
		 interact with it. Communication with the spawned process happens via stdio. For
		 communication via TCP, spawn a process manually and use |vim.lsp.rpc.connect()|
		
		@*param* `cmd` — Command to start the LSP server.
	**/
	inline static function start(cmd:Array<String>, ?dispatchers:nvim.type.vim.lsp.rpc.Dispatchers, ?extra_spawn_params:nvim.type.vim.lsp.rpc.ExtraSpawnParams):nvim.type.vim.lsp.rpc.PublicClient {
		final cmd:nvim.helper.Native.LuaArray<String> = cmd;
		final dispatchers:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.rpc.Dispatchers> = dispatchers;
		final extra_spawn_params:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.rpc.ExtraSpawnParams> = extra_spawn_params;
		return __start(cmd, dispatchers, extra_spawn_params);
	}

}