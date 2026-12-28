package nvim.type.vim.lsp.inlay_hint;

@:structInit class Bufstate {
	/**
		Last version of hints applied to this line
	**/
	extern public var applied : lua.Table<Int, Int>;

	/**
		client_id -> (lnum -> hints)
	**/
	extern public var client_hints : Null<lua.Table<Int, lua.Table<Int, lua.Table<Int, nvim.type.lsp.InlayHint>>>>;

	/**
		Whether inlay hints are enabled for this scope
	**/
	extern public var enabled : Bool;

	extern public var version : Null<Int>;

}