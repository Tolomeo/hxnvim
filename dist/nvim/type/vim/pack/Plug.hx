package nvim.type.vim.pack;

@:structInit class Plug {
	/**
		Gathered information about plugin.
	**/
	extern public var info : nvim.type.vim.pack.PlugInfo;

	extern public var path : String;

	extern public var spec : nvim.type.vim.pack.SpecResolved;

}