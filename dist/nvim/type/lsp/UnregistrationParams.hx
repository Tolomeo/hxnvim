package nvim.type.lsp;

@:structInit class UnregistrationParams {
	extern public var unregisterations : lua.Table<Int, nvim.type.lsp.Unregistration>;

}