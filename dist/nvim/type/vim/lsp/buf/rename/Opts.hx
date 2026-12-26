package nvim.type.vim.lsp.buf.rename;

@:structInit class Opts {
	/**
		
		 (default: current buffer)
	**/
	@:optional
	extern public var bufnr : Null<Int>;

	/**
		 @inlinedoc
		
		 Predicate used to filter clients. Receives a client as argument and
		 must return a boolean. Clients matching the predicate are included.
	**/
	@:optional
	extern public var filter : Null<(client:nvim.type.vim.lsp.Client) -> Null<Bool>>;

	/**
		
		 Restrict clients used for rename to ones where client.name matches
		 this field.
	**/
	@:optional
	extern public var name : Null<String>;

}