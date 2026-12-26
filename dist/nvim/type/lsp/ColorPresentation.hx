package nvim.type.lsp;

@:structInit class ColorPresentation {
	/**
		
		An optional array of additional {@link TextEdit text edits} that are applied when
		selecting this color presentation. Edits must not overlap with the main {@link ColorPresentation.textEdit edit} nor with themselves.
	**/
	@:optional
	extern public var additionalTextEdits : Null<lua.Table<Int, nvim.type.lsp.TextEdit>>;

	/**
		
		The label of this color presentation. It will be shown on the color
		picker header. By default this is also the text that is inserted when selecting
		this color presentation.
	**/
	extern public var label : String;

	/**
		
		An {@link TextEdit edit} which is applied to a document when selecting
		this presentation for the color.  When `falsy` the {@link ColorPresentation.label label}
		is used.
	**/
	@:optional
	extern public var textEdit : Null<nvim.type.lsp.TextEdit>;

}