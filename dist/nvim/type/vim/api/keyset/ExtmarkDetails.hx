package nvim.type.vim.api.keyset;

@:structInit class ExtmarkDetails {
	extern public var conceal : Null<String>;

	extern public var cursorline_hl_group : Null<String>;

	extern public var end_col : Null<Int>;

	extern public var end_right_gravity : Null<Int>;

	extern public var end_row : Null<Int>;

	extern public var hl_eol : Null<Bool>;

	extern public var hl_group : Null<String>;

	extern public var hl_mode : Null<String>;

	extern public var invalid : Null<Bool>;

	extern public var invalidate : Null<Bool>;

	extern public var line_hl_group : Null<String>;

	extern public var ns_id : Int;

	extern public var number_hl_group : Null<String>;

	extern public var priority : Null<Int>;

	extern public var right_gravity : Bool;

	extern public var sign_hl_group : Null<String>;

	extern public var sign_name : Null<String>;

	extern public var sign_text : Null<String>;

	extern public var spell : Null<Bool>;

	extern public var ui_watched : Null<Bool>;

	extern public var undo_restore : Null<Bool>;

	extern public var url : Null<String>;

	extern public var virt_lines : Null<lua.Table<Int, lua.Table<Int, lua.Table.AnyTable>>>;

	extern public var virt_lines_above : Null<Bool>;

	extern public var virt_lines_leftcol : Null<Bool>;

	extern public var virt_text : Null<lua.Table<Int, lua.Table.AnyTable>>;

	extern public var virt_text_hide : Null<Bool>;

	extern public var virt_text_pos : Null<String>;

	extern public var virt_text_repeat_linebreak : Null<Bool>;

	extern public var virt_text_win_col : Null<Int>;

}