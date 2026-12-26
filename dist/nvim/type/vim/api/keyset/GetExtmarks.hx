package nvim.type.vim.api.keyset;

@:structInit class GetExtmarks {
	@:optional
	extern public var details : Null<Bool>;

	@:optional
	extern public var hl_name : Null<Bool>;

	@:optional
	extern public var limit : Null<Int>;

	@:optional
	extern public var overlap : Null<Bool>;

	@:optional
	extern public var type : Null<String>;

}