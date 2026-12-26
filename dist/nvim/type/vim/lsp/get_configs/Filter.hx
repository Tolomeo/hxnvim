package nvim.type.vim.lsp.get_configs;

/**
	 Key-value pairs used to filter the returned configs.
**/
@:structInit class Filter {
	/**
		 @inlinedoc
		
		 If true, only return enabled configs. If false, only return configs that
		 aren't enabled.
	**/
	@:optional
	extern public var enabled : Null<Bool>;

	/**
		
		 Only return configs which attach to the given filetype.
	**/
	@:optional
	extern public var filetype : Null<String>;

}