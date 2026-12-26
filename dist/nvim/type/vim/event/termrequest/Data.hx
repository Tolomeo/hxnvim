package nvim.type.vim.event.termrequest;

@:structInit class Data {
	extern public var cursor : lua.Table<Int, Int>;

	extern public var sequence : String;

	extern public var terminator : String;

}