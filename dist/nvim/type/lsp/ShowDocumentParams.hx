package nvim.type.lsp;

/**
	Params to show a resource in the UI.
	
**/
@:structInit class ShowDocumentParams {
	/**
		
		Indicates to show the resource in an external program.
		To show, for example, `https://code.visualstudio.com/`
		in the default WEB browser set `external` to `true`.
	**/
	@:optional
	extern public var external : Null<Bool>;

	/**
		
		An optional selection range if the document is a text
		document. Clients might ignore the property if an
		external program is started or the file is not a text
		file.
	**/
	@:optional
	extern public var selection : Null<nvim.type.lsp.Range>;

	/**
		
		An optional property to indicate whether the editor
		showing the document should take focus or not.
		Clients might ignore this property if an external
		program is started.
	**/
	@:optional
	extern public var takeFocus : Null<Bool>;

	/**
		
		The uri to show.
	**/
	extern public var uri : nvim.type.lsp.URI;

}