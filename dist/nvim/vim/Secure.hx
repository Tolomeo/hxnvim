package nvim.vim;

@:native("vim.secure") extern class Secure {
	/**
		 If {path} is a file: attempt to read the file, prompting the user if the file should be
		 trusted.
		
		 If {path} is a directory: return true if the directory is trusted (non-recursive), prompting
		 the user as necessary.
		
		 The user's choice is persisted in a trust database at
		 $XDG_STATE_HOME/nvim/trust.
		
		
		@*param* `path` — Path to a file or directory to read.
		
		
		@*return* `If` — {path} is not trusted or does not exist, returns `nil`. Otherwise,
		
		        returns the contents of {path} if it is a file, or true if {path} is a directory.
	**/
	static function read(path:String):Null<haxe.extern.EitherType<Bool, String>>;

	@:native("trust")
	private static function __trust(opts:nvim.type.vim.trust.Opts):nvim.helper.Multireturn<Bool, String, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Manage the trust database.
		
		 The trust database is located at |$XDG_STATE_HOME|/nvim/trust.
		
		@*return* `success` — true if operation was successful
		
		@*return* `msg` — full path if operation was successful, else error message
	**/
	inline static function trust(opts:nvim.type.vim.trust.Opts):nvim.helper.Multireturn.Return2<Bool, String> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.trust.Opts> = opts;
		return __trust(opts);
	}

}