package nvim.type.vim.api.keyset;

@:structInit class ExtmarkDetails {
	@:optional
	extern public var conceal : Null<String>;

	@:optional
	extern public var cursorline_hl_group : Null<String>;

	@:optional
	extern public var end_col : Null<Int>;

	@:optional
	extern public var end_right_gravity : Null<Int>;

	@:optional
	extern public var end_row : Null<Int>;

	@:optional
	extern public var hl_eol : Null<Bool>;

	@:optional
	extern public var hl_group : Null<String>;

	@:optional
	extern public var hl_mode : Null<String>;

	@:optional
	extern public var invalid : Null<Bool>;

	@:optional
	extern public var invalidate : Null<Bool>;

	@:optional
	extern public var line_hl_group : Null<String>;

	extern public var ns_id : Int;

	@:optional
	extern public var number_hl_group : Null<String>;

	@:optional
	extern public var priority : Null<Int>;

	extern public var right_gravity : Bool;

	@:optional
	extern public var sign_hl_group : Null<String>;

	@:optional
	extern public var sign_name : Null<String>;

	@:optional
	extern public var sign_text : Null<String>;

	@:optional
	extern public var spell : Null<Bool>;

	@:optional
	extern public var ui_watched : Null<Bool>;

	@:optional
	extern public var undo_restore : Null<Bool>;

	@:optional
	extern public var url : Null<String>;

	@:optional
	extern public var virt_lines : Null<lua.Table<Int, lua.Table<Int, lua.Table.AnyTable>>>;

	@:optional
	extern public var virt_lines_above : Null<Bool>;

	@:optional
	extern public var virt_lines_leftcol : Null<Bool>;

	@:optional
	extern public var virt_text : Null<lua.Table<Int, lua.Table.AnyTable>>;

	@:optional
	extern public var virt_text_hide : Null<Bool>;

	@:optional
	extern public var virt_text_pos : Null<String>;

	@:optional
	extern public var virt_text_repeat_linebreak : Null<Bool>;

	@:optional
	extern public var virt_text_win_col : Null<Int>;

}