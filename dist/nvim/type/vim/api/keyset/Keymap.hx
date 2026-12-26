package nvim.type.vim.api.keyset;

@:structInit class Keymap {
	@:optional
	extern public var callback : Null<haxe.Constraints.Function>;

	@:optional
	extern public var desc : Null<String>;

	@:optional
	extern public var expr : Null<Bool>;

	@:optional
	extern public var noremap : Null<Bool>;

	@:optional
	extern public var nowait : Null<Bool>;

	@:optional
	extern public var replace_keycodes : Null<Bool>;

	@:optional
	extern public var script : Null<Bool>;

	@:optional
	extern public var silent : Null<Bool>;

	@:optional
	extern public var unique : Null<Bool>;

}