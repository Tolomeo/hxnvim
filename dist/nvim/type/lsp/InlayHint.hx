package nvim.type.lsp;

/**
	Inlay hint information.
	
**/
@:structInit class InlayHint {
	/**
		
		A data entry field that is preserved on an inlay hint between
		a `textDocument/inlayHint` and a `inlayHint/resolve` request.
	**/
	@:optional
	extern public var data : Null<nvim.type.lsp.LSPAny>;

	/**
		
		The kind of this hint. Can be omitted in which case the client
		should fall back to a reasonable default.
	**/
	@:optional
	extern public var kind : Null<nvim.type.lsp.InlayHintKind>;

	/**
		
		The label of this hint. A human readable string or an array of
		InlayHintLabelPart label parts.
		
		*Note* that neither the string nor the label part can be empty.
	**/
	extern public var label : haxe.extern.EitherType<String, lua.Table<Int, nvim.type.lsp.InlayHintLabelPart>>;

	/**
		
		Render padding before the hint.
		
		Note: Padding should use the editor's background color, not the
		background color of the hint itself. That means padding can be used
		to visually align/separate an inlay hint.
	**/
	@:optional
	extern public var paddingLeft : Null<Bool>;

	/**
		
		Render padding after the hint.
		
		Note: Padding should use the editor's background color, not the
		background color of the hint itself. That means padding can be used
		to visually align/separate an inlay hint.
	**/
	@:optional
	extern public var paddingRight : Null<Bool>;

	/**
		
		The position of this hint.
		
		If multiple hints have the same position, they will be shown in the order
		they appear in the response.
	**/
	extern public var position : nvim.type.lsp.Position;

	/**
		
		Optional text edits that are performed when accepting this inlay hint.
		
		*Note* that edits are expected to change the document so that the inlay
		hint (or its nearest variant) is now part of the document and the inlay
		hint itself is now obsolete.
	**/
	@:optional
	extern public var textEdits : Null<lua.Table<Int, nvim.type.lsp.TextEdit>>;

	/**
		
		The tooltip text when you hover over this item.
	**/
	@:optional
	extern public var tooltip : Null<haxe.extern.EitherType<String, nvim.type.lsp.MarkupContent>>;

}