package nvim.type.vim.event.lsptokenupdate;

@:structInit class Data {
	extern public var client_id : Int;

	extern public var token : lua.Table.AnyTable;

}