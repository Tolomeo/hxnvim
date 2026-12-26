package nvim.type.lsp;

/**
	An inlay hint label part allows for interactive and composite labels
	of inlay hints.
	
**/
@:structInit class InlayHintLabelPart {
	/**
		
		An optional command for this label part.
		
		Depending on the client capability `inlayHint.resolveSupport` clients
		might resolve this property late using the resolve request.
	**/
	@:optional
	extern public var command : Null<nvim.type.lsp.Command>;

	/**
		
		An optional source code location that represents this
		label part.
		
		The editor will use this location for the hover and for code navigation
		features: This part will become a clickable link that resolves to the
		definition of the symbol at the given location (not necessarily the
		location itself), it shows the hover that shows at the given location,
		and it shows a context menu with further code navigation commands.
		
		Depending on the client capability `inlayHint.resolveSupport` clients
		might resolve this property late using the resolve request.
	**/
	@:optional
	extern public var location : Null<nvim.type.lsp.Location>;

	/**
		
		The tooltip text when you hover over this label part. Depending on
		the client capability `inlayHint.resolveSupport` clients might resolve
		this property late using the resolve request.
	**/
	@:optional
	extern public var tooltip : Null<haxe.extern.EitherType<String, nvim.type.lsp.MarkupContent>>;

	/**
		
		The value of this label part.
	**/
	extern public var value : String;

}