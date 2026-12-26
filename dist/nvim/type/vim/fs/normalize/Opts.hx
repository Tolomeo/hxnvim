package nvim.type.vim.fs.normalize;

@:structInit class Opts {
	@:optional
	extern private var _fast : Null<Bool>;

	/**
		 @inlinedoc
		
		 Expand environment variables.
		 (default: `true`)
	**/
	@:optional
	extern public var expand_env : Null<Bool>;

	/**
		
		 Path is a Windows path.
		 (default: `true` in Windows, `false` otherwise)
	**/
	@:optional
	extern public var win : Null<Bool>;

}