package nvim.type.vim.api.keyset;

@:structInit class Redraw {
	@:optional
	extern public var buf : Null<Int>;

	@:optional
	extern public var cursor : Null<Bool>;

	@:optional
	extern public var flush : Null<Bool>;

	@:optional
	extern public var range : Null<lua.Table<Int, Any>>;

	@:optional
	extern public var statuscolumn : Null<Bool>;

	@:optional
	extern public var statusline : Null<Bool>;

	@:optional
	extern public var tabline : Null<Bool>;

	@:optional
	extern public var valid : Null<Bool>;

	@:optional
	extern public var win : Null<Int>;

	@:optional
	extern public var winbar : Null<Bool>;

}