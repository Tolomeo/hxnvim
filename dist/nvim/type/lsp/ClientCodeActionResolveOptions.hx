package nvim.type.lsp;

@:structInit class ClientCodeActionResolveOptions {
	/**
		
		The properties that a client can resolve lazily.
	**/
	extern public var properties : lua.Table<Int, String>;

}