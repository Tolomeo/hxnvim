package nvim.type.lsp;

@:structInit class ClientSymbolResolveOptions {
	/**
		
		The properties that a client can resolve lazily. Usually
		`location.range`
	**/
	extern public var properties : lua.Table<Int, String>;

}