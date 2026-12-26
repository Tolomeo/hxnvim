package nvim.type.vim.event.progress;

@:structInit class Data {
	@:optional
	extern public var data : Null<lua.Table.AnyTable>;

	extern public var id : Any;

	@:optional
	extern public var percent : Null<Int>;

	@:optional
	extern public var source : Null<String>;

	@:optional
	extern public var status : Null<String>;

	extern public var text : lua.Table<Int, String>;

	@:optional
	extern public var title : Null<String>;

}