package nvim.type.vim.lsp.util.show_document;

@:structInit class Opts {
	/**
		
		 Whether to focus/jump to location if possible.
		 (defaults: true)
	**/
	@:optional
	extern public var focus : Null<Bool>;

	/**
		 @inlinedoc
		
		 Jump to existing window if buffer is already open.
	**/
	@:optional
	extern public var reuse_win : Null<Bool>;

}