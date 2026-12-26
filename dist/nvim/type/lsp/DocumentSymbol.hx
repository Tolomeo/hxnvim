package nvim.type.lsp;

/**
	Represents programming constructs like variables, classes, interfaces etc.
	that appear in a document. Document symbols can be hierarchical and they
	have two ranges: one that encloses its definition and one that points to
	its most interesting range, e.g. the range of an identifier.
**/
@:structInit class DocumentSymbol {
	/**
		
		Children of this symbol, e.g. properties of a class.
	**/
	@:optional
	extern public var children : Null<lua.Table<Int, nvim.type.lsp.DocumentSymbol>>;

	/**
		
		Indicates if this symbol is deprecated.
		
	**/
	@:optional
	extern public var deprecated : Null<Bool>;

	/**
		
		More detail for this symbol, e.g the signature of a function.
	**/
	@:optional
	extern public var detail : Null<String>;

	/**
		
		The kind of this symbol.
	**/
	extern public var kind : nvim.type.lsp.SymbolKind;

	/**
		
		The name of this symbol. Will be displayed in the user interface and therefore must not be
		an empty string or a string only consisting of white spaces.
	**/
	extern public var name : String;

	/**
		
		The range enclosing this symbol not including leading/trailing whitespace but everything else
		like comments. This information is typically used to determine if the clients cursor is
		inside the symbol to reveal in the symbol in the UI.
	**/
	extern public var range : nvim.type.lsp.Range;

	/**
		
		The range that should be selected and revealed when this symbol is being picked, e.g the name of a function.
		Must be contained by the `range`.
	**/
	extern public var selectionRange : nvim.type.lsp.Range;

	/**
		
		Tags for this document symbol.
		
	**/
	@:optional
	extern public var tags : Null<lua.Table<Int, nvim.type.lsp.SymbolTag>>;

}