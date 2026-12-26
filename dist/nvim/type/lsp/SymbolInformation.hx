package nvim.type.lsp;

/**
	Represents information about programming constructs like variables, classes,
	interfaces etc.
**/
@:structInit class SymbolInformation {
	/**
		
		The name of the symbol containing this symbol. This information is for
		user interface purposes (e.g. to render a qualifier in the user interface
		if necessary). It can't be used to re-infer a hierarchy for the document
		symbols.
	**/
	@:optional
	extern public var containerName : Null<String>;

	/**
		
		Indicates if this symbol is deprecated.
		
	**/
	@:optional
	extern public var deprecated : Null<Bool>;

	/**
		
		The kind of this symbol.
	**/
	extern public var kind : nvim.type.lsp.SymbolKind;

	/**
		
		The location of this symbol. The location's range is used by a tool
		to reveal the location in the editor. If the symbol is selected in the
		tool the range's start information is used to position the cursor. So
		the range usually spans more than the actual symbol's name and does
		normally include things like visibility modifiers.
		
		The range doesn't have to denote a node range in the sense of an abstract
		syntax tree. It can therefore not be used to re-construct a hierarchy of
		the symbols.
	**/
	extern public var location : nvim.type.lsp.Location;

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