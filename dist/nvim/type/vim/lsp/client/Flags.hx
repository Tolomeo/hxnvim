package nvim.type.vim.lsp.client;

@:structInit class Flags {
	/**
		 @inlinedoc
		
		 Allow using incremental sync for buffer edits
		 (default: `true`)
	**/
	@:optional
	extern public var allow_incremental_sync : Null<Bool>;

	/**
		
		 Debounce `didChange` notifications to the server by the given number in milliseconds.
		 (default: `150`)
	**/
	@:optional
	extern public var debounce_text_changes : Null<Int>;

}