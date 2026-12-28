package nvim.type.vim.api.keyset;

@:structInit class Keymap {
	extern public var callback : Null<haxe.Constraints.Function>;

	extern public var desc : Null<String>;

	extern public var expr : Null<Bool>;

	extern public var noremap : Null<Bool>;

	extern public var nowait : Null<Bool>;

	extern public var replace_keycodes : Null<Bool>;

	extern public var script : Null<Bool>;

	extern public var silent : Null<Bool>;

	extern public var unique : Null<Bool>;

}