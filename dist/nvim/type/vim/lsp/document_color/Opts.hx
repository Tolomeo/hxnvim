package nvim.type.vim.lsp.document_color;

/**
	 @inlinedoc
**/
@:structInit class Opts {
	/**
		
		 Highlight style. It can be one of the pre-defined styles, a string to be used as virtual text, or a
		 function that receives the buffer handle, the range (start line, start col, end line, end col) and
		 the resolved hex color. (default: `'background'`)
	**/
	@:optional
	extern public var style : Null<haxe.extern.EitherType<String, (bufnr:Int, range:nvim.type.vim.Range, hex_code:String) -> Dynamic>>;

}