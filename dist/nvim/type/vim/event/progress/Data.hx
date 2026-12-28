package nvim.type.vim.event.progress;

@:structInit class Data {
	extern public var data : Null<lua.Table.AnyTable>;

	extern public var id : Any;

	extern public var percent : Null<Int>;

	extern public var source : Null<String>;

	extern public var status : Null<String>;

	extern public var text : lua.Table<Int, String>;

	extern public var title : Null<String>;

}