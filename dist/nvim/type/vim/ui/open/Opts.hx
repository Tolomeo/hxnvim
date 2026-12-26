package nvim.type.vim.ui.open;

@:structInit class Opts {
	/**
		
		 Command used to open the path or URL.
	**/
	@:optional
	extern public var cmd : Null<lua.Table<Int, String>>;

}