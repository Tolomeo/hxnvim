package nvim.type.vim;

@:structInit class SystemOpts {
	/**
		
		 `env` defines the job environment exactly, instead of merging current environment. Note: if
		 `env` is `nil`, the current environment is used but without `NVIM` set.
	**/
	@:optional
	extern public var clear_env : Null<Bool>;

	/**
		 @inlinedoc
		
		 Set the current working directory for the sub-process.
	**/
	@:optional
	extern public var cwd : Null<String>;

	/**
		
		 Spawn the child process in a detached state - this will make it a process group leader, and will
		 effectively enable the child to keep running after the parent exits. Note that the child process
		 will still keep the parent's event loop alive unless the parent process calls [uv.unref()] on
		 the child's process handle.
	**/
	@:optional
	extern public var detach : Null<Bool>;

	/**
		
		 Set environment variables for the new process. Inherits the current environment with `NVIM` set
		 to |v:servername|.
	**/
	@:optional
	extern public var env : Null<lua.Table<String, haxe.extern.EitherType<String, Float>>>;

	/**
		
		 Handle output from stderr.
		 (Default: `true`)
	**/
	@:optional
	extern public var stderr : Null<haxe.extern.EitherType<Bool, (?err:String, ?data:String) -> Dynamic>>;

	/**
		
		 If `true`, then a pipe to stdin is opened and can be written to via the `write()` method to
		 SystemObj. If `string` or `string[]` then will be written to stdin and closed.
	**/
	@:optional
	extern public var stdin : Null<haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table<Int, String>, Bool>>>;

	/**
		
		 Handle output from stdout.
		 (Default: `true`)
	**/
	@:optional
	extern public var stdout : Null<haxe.extern.EitherType<Bool, (?err:String, ?data:String) -> Dynamic>>;

	/**
		
		 Handle stdout and stderr as text. Normalizes line endings by replacing `\r\n` with `\n`.
	**/
	@:optional
	extern public var text : Null<Bool>;

	/**
		
		 Run the command with a time limit in ms. Upon timeout the process is sent the TERM signal (15)
		 and the exit code is set to 124.
	**/
	@:optional
	extern public var timeout : Null<Int>;

}