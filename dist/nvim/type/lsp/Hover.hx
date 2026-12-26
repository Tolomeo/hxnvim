package nvim.type.lsp;

/**
	The result of a hover request.
**/
@:structInit class Hover {
	/**
		
		The hover's content
	**/
	extern public var contents : haxe.extern.EitherType<nvim.type.lsp.MarkedString, haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.MarkedString>, nvim.type.lsp.MarkupContent>>;

	/**
		
		An optional range inside the text document that is used to
		visualize the hover, e.g. by changing the background color.
	**/
	@:optional
	extern public var range : Null<nvim.type.lsp.Range>;

}