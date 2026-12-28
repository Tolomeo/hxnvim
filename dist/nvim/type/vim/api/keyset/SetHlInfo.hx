package nvim.type.vim.api.keyset;

@:structInit class SetHlInfo {
	extern public var altfont : Null<Bool>;

	extern public var bg : Null<haxe.extern.EitherType<String, Int>>;

	extern public var blend : Null<Int>;

	extern public var bold : Null<Bool>;

	extern public var cterm : Null<nvim.type.vim.api.keyset.hl_info.Cterm>;

	extern public var ctermbg : Null<Int>;

	extern public var ctermfg : Null<Int>;

	@:native("default")
	extern public var default_ : Null<Bool>;

	extern public var fg : Null<haxe.extern.EitherType<String, Int>>;

	extern public var force : Null<Bool>;

	extern public var italic : Null<Bool>;

	extern public var link : Null<String>;

	extern public var nocombine : Null<Bool>;

	extern public var reverse : Null<Bool>;

	extern public var sp : Null<haxe.extern.EitherType<String, Int>>;

	extern public var standout : Null<Bool>;

	extern public var strikethrough : Null<Bool>;

	extern public var undercurl : Null<Bool>;

	extern public var underdashed : Null<Bool>;

	extern public var underdotted : Null<Bool>;

	extern public var underdouble : Null<Bool>;

	extern public var underline : Null<Bool>;

}