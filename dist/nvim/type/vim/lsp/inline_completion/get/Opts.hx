package nvim.type.vim.lsp.inline_completion.get;

@:structInit class Opts {
	/**
		
		 Buffer handle, or 0 for current.
		 (default: 0)
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		
		 A callback triggered when a completion item is accepted.
		 You can use it to modify the completion item that is about to be accepted
		 and return it to apply the changes,
		 or return `nil` to prevent the changes from being applied to the buffer
		 so you can implement custom behavior.
	**/
	@:optional
	extern public var on_accept : Null<(item:nvim.type.vim.lsp.inline_completion.Item) -> Null<nvim.type.vim.lsp.inline_completion.Item>>;

}