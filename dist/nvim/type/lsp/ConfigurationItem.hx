package nvim.type.lsp;

@:structInit class ConfigurationItem {
	/**
		
		The scope to get the configuration section for.
	**/
	extern public var scopeUri : Null<nvim.type.lsp.URI>;

	/**
		
		The configuration section asked for.
	**/
	extern public var section : Null<String>;

}