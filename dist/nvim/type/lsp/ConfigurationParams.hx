package nvim.type.lsp;

/**
	The parameters of a configuration request.
**/
@:structInit class ConfigurationParams {
	extern public var items : lua.Table<Int, nvim.type.lsp.ConfigurationItem>;

}