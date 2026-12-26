package nvim.type.vim.lsp.buf.code_action;

@:structInit class Opts {
	/**
		
		 When set to `true`, and there is just one remaining action
		 (after filtering), the action is applied without user query.
	**/
	@:optional
	extern public var apply : Null<Bool>;

	/**
		 @inlinedoc
		
	**/
	@:optional
	extern public var context : Null<nvim.type.vim.lsp.buf.code_action.Context>;

	/**
		
		 Predicate taking a code action or command and the provider's ID.
		 If it returns false, the action is filtered out.
	**/
	@:optional
	extern public var filter : Null<(x:haxe.extern.EitherType<nvim.type.lsp.CodeAction, nvim.type.lsp.Command>, client_id:Int) -> Bool>;

	/**
		
		 Range for which code actions should be requested.
		 If in visual mode this defaults to the active selection.
		 Table must contain `start` and `end` keys with {row,col} tuples
		 using mark-like indexing. See |api-indexing|
	**/
	@:optional
	extern public var range : Null<{ var start : lua.Table<Int, Int>; var end : lua.Table<Int, Int>; }>;

}