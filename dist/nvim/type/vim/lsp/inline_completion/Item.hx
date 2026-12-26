package nvim.type.vim.lsp.inline_completion;

@:structInit class Item {
	@:optional
	extern public var _filter_text : Null<String>;

	/**
		The index among all items form all clients.
	**/
	extern public var _index : Int;

	/**
		Client ID
	**/
	extern public var client_id : Int;

	/**
		Corresponding server command.
	**/
	@:optional
	extern public var command : Null<nvim.type.lsp.Command>;

	/**
		The text to be inserted, can be a snippet.
	**/
	extern public var insert_text : haxe.extern.EitherType<String, nvim.type.lsp.StringValue>;

	/**
		Which range it be applied.
	**/
	@:optional
	extern public var range : Null<nvim.type.vim.Range>;

}