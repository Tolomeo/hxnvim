package nvim.type.vim.keymap.set;

/**
	 Table of |:map-arguments|.
	 Same as |nvim_set_keymap()| {opts}, except:
	 - {replace_keycodes} defaults to `true` if "expr" is `true`.
	 - {noremap} is not supported; use {remap} instead (see below).
	
	 Also accepts:
**/
@:structInit class Opts {
	/**
		 @inlinedoc
		
		 Creates buffer-local mapping, `0` for current buffer.
	**/
	@:optional
	extern public var buf : Null<Int>;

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

	/**
		
		 Make the mapping recursive. Inverse of {noremap}.
		 (Default: `false`)
	**/
	@:optional
	extern public var remap : Null<Bool>;

	@:optional
	extern public var replace_keycodes : Null<Bool>;

	@:optional
	extern public var script : Null<Bool>;

	@:optional
	extern public var silent : Null<Bool>;

	@:optional
	extern public var unique : Null<Bool>;

}