package nvim.type.lsp;

/**
	A special workspace symbol that supports locations without a range.
	
	See also SymbolInformation.
	
**/
@:structInit class WorkspaceSymbol {
	/**
		
		The name of the symbol containing this symbol. This information is for
		user interface purposes (e.g. to render a qualifier in the user interface
		if necessary). It can't be used to re-infer a hierarchy for the document
		symbols.
	**/
	@:optional
	extern public var containerName : Null<String>;

	/**
		
		A data entry field that is preserved on a workspace symbol between a
		workspace symbol request and a workspace symbol resolve request.
	**/
	@:optional
	extern public var data : Null<nvim.type.lsp.LSPAny>;

	/**
		
		The kind of this symbol.
	**/
	extern public var kind : nvim.type.lsp.SymbolKind;

	/**
		
		The location of the symbol. Whether a server is allowed to
		return a location without a range depends on the client
		capability `workspace.symbol.resolveSupport`.
		
		See SymbolInformation#location for more details.
	**/
	extern public var location : haxe.extern.EitherType<nvim.type.lsp.Location, nvim.type.lsp.LocationUriOnly>;

	/**
		
		The name of this symbol.
	**/
	extern public var name : String;

	/**
		
		Tags for this symbol.
		
	**/
	@:optional
	extern public var tags : Null<lua.Table<Int, nvim.type.lsp.SymbolTag>>;

}