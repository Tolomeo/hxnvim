package nvim.type.vim.event.lsprequest;

@:structInit class Data {
	extern public var client_id : Int;

	extern public var request : lua.Table.AnyTable;

	extern public var request_id : Int;

}