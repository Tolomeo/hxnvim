package nvim.type.lsp;

/**
	Registration options for a {@link WorkspaceSymbolRequest}.
**/
@:structInit class WorkspaceSymbolRegistrationOptions {
	/**
		
		The server provides support to resolve additional
		information for a workspace symbol.
		
	**/
	extern public var resolveProvider : Null<Bool>;

	extern public var workDoneProgress : Null<Bool>;

}