package nvim.type.vim.lsp.document_color;

@:structInit class HighlightInfo {
	/**
		Resolved HEX color
	**/
	extern public var hex_code : String;

	/**
		Highlight group name. Won't be present if the style is a custom function.
	**/
	@:optional
	extern public var hl_group : Null<String>;

	/**
		Unprocessed LSP color information
	**/
	extern public var lsp_info : nvim.type.lsp.ColorInformation;

	/**
		Range of the highlight
	**/
	extern public var range : nvim.type.vim.Range;

}