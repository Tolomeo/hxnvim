package nvim.type.vim.fs.normalize;

@:structInit class Opts {
	extern private var _fast : Null<Bool>;

	/**
		 @inlinedoc
		
		 Expand environment variables.
		 (default: `true`)
	**/
	extern public var expand_env : Null<Bool>;

	/**
		
		 Path is a Windows path.
		 (default: `true` in Windows, `false` otherwise)
	**/
	extern public var win : Null<Bool>;

}