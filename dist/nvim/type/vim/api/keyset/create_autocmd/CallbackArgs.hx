package nvim.type.vim.api.keyset.create_autocmd;

@:structInit class CallbackArgs {
	/**
		expanded value of <abuf>
	**/
	extern public var buf : Int;

	/**
		arbitrary data passed from |nvim_exec_autocmds()|
	**/
	@:optional
	extern public var data : Null<Any>;

	/**
		name of the triggered event |autocmd-events|
	**/
	extern public var event : String;

	/**
		expanded value of <afile>
	**/
	extern public var file : String;

	/**
		autocommand group id, if any
	**/
	@:optional
	extern public var group : Null<Int>;

	/**
		autocommand id
	**/
	extern public var id : Int;

	/**
		expanded value of <amatch>
	**/
	extern public var match : String;

}