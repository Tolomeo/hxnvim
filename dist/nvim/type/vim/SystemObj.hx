package nvim.type.vim;

@:structInit class SystemObj {
	extern private var _state : nvim.type.vim.SystemState;

	@:native("_timeout")
	private extern function ___timeout(?signal:nvim.type.vim.SystemSig):Dynamic;

	inline private function _timeout(?signal:nvim.type.vim.SystemSig):Dynamic {
		final signal:nvim.helper.Native.LuaObject<nvim.type.vim.SystemSig> = signal;
		return ___timeout(signal);
	}

	/**
		Command name and args
	**/
	extern public var cmd : lua.Table<Int, String>;

	/**
		 Checks if the process handle is closing or already closed.
		
		 This method returns `true` if the underlying process handle is either
		 `nil` or is in the process of closing. It is useful for determining
		 whether it is safe to perform operations on the process handle.
	**/
	extern public function is_closing():Bool;

	/**
		 Sends a signal to the process.
		
		 The signal can be specified as an integer or as a string.
		
		 Example:
		 ```lua
		 local obj = vim.system({'sleep', '10'})
		 obj:kill('sigterm') -- sends SIGTERM to the process
		 ```
		
		@*param* `signal` — Signal to send to the process. See |luv-constants|.
	**/
	extern public function kill(signal:haxe.extern.EitherType<String, Int>):Dynamic;

	/**
		Process ID
	**/
	extern public var pid : Int;

	/**
		 Waits for the process to complete or until the specified timeout elapses.
		
		 This method blocks execution until the associated process has exited or
		 the optional `timeout` (in milliseconds) has been reached. If the process
		 does not exit before the timeout, it is forcefully terminated with SIGKILL
		 (signal 9), and the exit code is set to 124.
		
		 If no `timeout` is provided, the method will wait indefinitely (or use the
		 timeout specified in the options when the process was started).
		
		 Example:
		 ```lua
		 local obj = vim.system({'echo', 'hello'}, { text = true })
		 local result = obj:wait(1000) -- waits up to 1000ms
		 print(result.code, result.signal, result.stdout, result.stderr)
		 ```
	**/
	extern public function wait(?timeout:Int):nvim.type.vim.SystemCompleted;

	/**
		 Writes data to the stdin of the process or closes stdin.
		
		 If `data` is a list of strings, each string is written followed by a
		 newline.
		
		 If `data` is a string, it is written as-is.
		
		 If `data` is `nil`, the write side of the stream is shut down and the pipe
		 is closed.
		
		 Example:
		 ```lua
		 local obj = vim.system({'cat'}, { stdin = true })
		 obj:write({'hello', 'world'}) -- writes 'hello\nworld\n' to stdin
		 obj:write(nil) -- closes stdin
		 ```
	**/
	extern public function write(?data:Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>):Dynamic;

}