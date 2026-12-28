package nvim.type.vim.treesitter.language.add;

@:structInit class Opts {
	/**
		
		Optional path the parser is located at
	**/
	extern public var path : Null<String>;

	/**
		
		Internal symbol name for the language to load
	**/
	extern public var symbol_name : Null<String>;

}