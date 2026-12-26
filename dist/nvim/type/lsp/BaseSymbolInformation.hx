package nvim.type.lsp;

/**
	A base for all symbol information.
**/
@:structInit class BaseSymbolInformation {
	/**
		
		The name of the symbol containing this symbol. This information is for
		user interface purposes (e.g. to render a qualifier in the user interface
		if necessary). It can't be used to re-infer a hierarchy for the document
		symbols.
	**/
	@:optional
	extern public var containerName : Null<String>;

	/**
		
		The kind of this symbol.
	**/
	extern public var kind : nvim.type.lsp.SymbolKind;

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