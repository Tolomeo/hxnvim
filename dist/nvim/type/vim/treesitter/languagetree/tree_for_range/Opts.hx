package nvim.type.vim.treesitter.languagetree.tree_for_range;

@:structInit class Opts {
	/**
		 @inlinedoc
		
		 Ignore injected languages
		 (default: `true`)
	**/
	@:optional
	extern public var ignore_injections : Null<Bool>;

}