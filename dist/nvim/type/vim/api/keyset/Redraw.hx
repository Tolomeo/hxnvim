package nvim.type.vim.api.keyset;

@:structInit class Redraw {
	extern public var buf : Null<Int>;

	extern public var cursor : Null<Bool>;

	extern public var flush : Null<Bool>;

	extern public var range : Null<lua.Table<Int, Any>>;

	extern public var statuscolumn : Null<Bool>;

	extern public var statusline : Null<Bool>;

	extern public var tabline : Null<Bool>;

	extern public var valid : Null<Bool>;

	extern public var win : Null<Int>;

	extern public var winbar : Null<Bool>;

}