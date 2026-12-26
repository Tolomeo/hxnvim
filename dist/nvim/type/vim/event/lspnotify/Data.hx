package nvim.type.vim.event.lspnotify;

@:structInit class Data {
	extern public var client_id : Int;

	extern public var method : String;

	extern public var params : lua.Table.AnyTable;

}