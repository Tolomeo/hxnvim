package nvim.type.lsp;

/**
	Notebook specific client capabilities.
	
**/
@:structInit class NotebookDocumentSyncClientCapabilities {
	/**
		
		Whether implementation supports dynamic registration. If this is
		set to `true` the client supports the new
		`(TextDocumentRegistrationOptions & StaticRegistrationOptions)`
		return value for the corresponding server capability as well.
	**/
	@:optional
	extern public var dynamicRegistration : Null<Bool>;

	/**
		
		The client supports sending execution summary data per cell.
	**/
	@:optional
	extern public var executionSummarySupport : Null<Bool>;

}