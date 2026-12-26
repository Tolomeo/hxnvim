package nvim.type.vim.api.keyset;

@:structInit class SetExtmark {
	@:optional
	extern public var _subpriority : Null<Int>;

	@:optional
	extern public var conceal : Null<String>;

	@:optional
	extern public var conceal_lines : Null<String>;

	@:optional
	extern public var cursorline_hl_group : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var end_col : Null<Int>;

	@:optional
	extern public var end_line : Null<Int>;

	@:optional
	extern public var end_right_gravity : Null<Bool>;

	@:optional
	extern public var end_row : Null<Int>;

	@:optional
	extern public var ephemeral : Null<Bool>;

	@:optional
	extern public var hl_eol : Null<Bool>;

	@:optional
	extern public var hl_group : Null<Any>;

	@:optional
	extern public var hl_mode : Null<String>;

	@:optional
	extern public var id : Null<Int>;

	@:optional
	extern public var invalidate : Null<Bool>;

	@:optional
	extern public var line_hl_group : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var number_hl_group : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var priority : Null<Int>;

	@:optional
	extern public var right_gravity : Null<Bool>;

	@:optional
	extern public var scoped : Null<Bool>;

	@:optional
	extern public var sign_hl_group : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var sign_text : Null<String>;

	@:optional
	extern public var spell : Null<Bool>;

	@:optional
	extern public var strict : Null<Bool>;

	@:optional
	extern public var ui_watched : Null<Bool>;

	@:optional
	extern public var undo_restore : Null<Bool>;

	@:optional
	extern public var url : Null<String>;

	@:optional
	extern public var virt_lines : Null<lua.Table<Int, Any>>;

	@:optional
	extern public var virt_lines_above : Null<Bool>;

	@:optional
	extern public var virt_lines_leftcol : Null<Bool>;

	@:optional
	extern public var virt_lines_overflow : Null<String>;

	@:optional
	extern public var virt_text : Null<lua.Table<Int, Any>>;

	@:optional
	extern public var virt_text_hide : Null<Bool>;

	@:optional
	extern public var virt_text_pos : Null<String>;

	@:optional
	extern public var virt_text_repeat_linebreak : Null<Bool>;

	@:optional
	extern public var virt_text_win_col : Null<Int>;

}