package nvim.type.vim.api.keyset;

@:structInit class Highlight {
	@:optional
	extern public var altfont : Null<Bool>;

	@:optional
	extern public var background : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var bg : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var bg_indexed : Null<Bool>;

	@:optional
	extern public var blend : Null<Int>;

	@:optional
	extern public var blink : Null<Bool>;

	@:optional
	extern public var bold : Null<Bool>;

	@:optional
	extern public var conceal : Null<Bool>;

	@:optional
	extern public var cterm : Null<nvim.type.vim.api.keyset.HighlightCterm>;

	@:optional
	extern public var ctermbg : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var ctermfg : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	@:native("default")
	extern public var default_ : Null<Bool>;

	@:optional
	extern public var dim : Null<Bool>;

	@:optional
	extern public var fallback : Null<Bool>;

	@:optional
	extern public var fg : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var fg_indexed : Null<Bool>;

	@:optional
	extern public var force : Null<Bool>;

	@:optional
	extern public var foreground : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var italic : Null<Bool>;

	@:optional
	extern public var link : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var link_global : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var nocombine : Null<Bool>;

	@:optional
	extern public var overline : Null<Bool>;

	@:optional
	extern public var reverse : Null<Bool>;

	@:optional
	extern public var sp : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var special : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var standout : Null<Bool>;

	@:optional
	extern public var strikethrough : Null<Bool>;

	@:optional
	extern public var undercurl : Null<Bool>;

	@:optional
	extern public var underdashed : Null<Bool>;

	@:optional
	extern public var underdotted : Null<Bool>;

	@:optional
	extern public var underdouble : Null<Bool>;

	@:optional
	extern public var underline : Null<Bool>;

	@:optional
	extern public var update : Null<Bool>;

	@:optional
	extern public var url : Null<String>;

}