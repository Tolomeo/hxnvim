package nvim.type.lsp;

/**
	Registration options for a {@link WorkspaceSymbolRequest}.
**/
@:structInit class WorkspaceSymbolRegistrationOptions {
	/**
		
		The server provides support to resolve additional
		information for a workspace symbol.
		
	**/
	@:optional
	extern public var resolveProvider : Null<Bool>;

	@:optional
	extern public var workDoneProgress : Null<Bool>;

}