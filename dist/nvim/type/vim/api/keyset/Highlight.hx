package nvim.type.vim.api.keyset;

@:structInit class Highlight {
	extern public var altfont : Null<Bool>;

	extern public var background : Null<haxe.extern.EitherType<String, Int>>;

	extern public var bg : Null<haxe.extern.EitherType<String, Int>>;

	extern public var bg_indexed : Null<Bool>;

	extern public var blend : Null<Int>;

	extern public var blink : Null<Bool>;

	extern public var bold : Null<Bool>;

	extern public var conceal : Null<Bool>;

	extern public var cterm : Null<nvim.type.vim.api.keyset.HighlightCterm>;

	extern public var ctermbg : Null<haxe.extern.EitherType<String, Int>>;

	extern public var ctermfg : Null<haxe.extern.EitherType<String, Int>>;

	@:native("default")
	extern public var default_ : Null<Bool>;

	extern public var dim : Null<Bool>;

	extern public var fallback : Null<Bool>;

	extern public var fg : Null<haxe.extern.EitherType<String, Int>>;

	extern public var fg_indexed : Null<Bool>;

	extern public var force : Null<Bool>;

	extern public var foreground : Null<haxe.extern.EitherType<String, Int>>;

	extern public var italic : Null<Bool>;

	extern public var link : Null<haxe.extern.EitherType<String, Int>>;

	extern public var link_global : Null<haxe.extern.EitherType<String, Int>>;

	extern public var nocombine : Null<Bool>;

	extern public var overline : Null<Bool>;

	extern public var reverse : Null<Bool>;

	extern public var sp : Null<haxe.extern.EitherType<String, Int>>;

	extern public var special : Null<haxe.extern.EitherType<String, Int>>;

	extern public var standout : Null<Bool>;

	extern public var strikethrough : Null<Bool>;

	extern public var undercurl : Null<Bool>;

	extern public var underdashed : Null<Bool>;

	extern public var underdotted : Null<Bool>;

	extern public var underdouble : Null<Bool>;

	extern public var underline : Null<Bool>;

	extern public var update : Null<Bool>;

	extern public var url : Null<String>;

}