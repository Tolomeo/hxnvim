package nvim.type.lsp;

/**
	The parameters of a change configuration notification.
**/
@:structInit class DidChangeConfigurationParams {
	/**
		
		The actual changed settings
	**/
	extern public var settings : nvim.type.lsp.LSPAny;

}