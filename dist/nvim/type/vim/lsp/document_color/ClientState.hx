package nvim.type.vim.lsp.document_color;

@:structInit class ClientState {
	/**
		Last buffer version for which we applied color ranges
	**/
	@:optional
	extern public var applied_version : Null<Int>;

	/**
		Processed highlight information
	**/
	extern public var hl_info : lua.Table<Int, nvim.type.vim.lsp.document_color.HighlightInfo>;

	/**
		Extmark namespace for this client
	**/
	extern public var namespace : Int;

	/**
		Buffer version for which the color ranges correspond to
	**/
	@:optional
	extern public var processed_version : Null<Int>;

}