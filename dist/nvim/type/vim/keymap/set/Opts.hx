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
	extern public var buf : Null<Int>;

	extern public var callback : Null<haxe.Constraints.Function>;

	extern public var desc : Null<String>;

	extern public var expr : Null<Bool>;

	extern public var noremap : Null<Bool>;

	extern public var nowait : Null<Bool>;

	/**
		
		 Make the mapping recursive. Inverse of {noremap}.
		 (Default: `false`)
	**/
	extern public var remap : Null<Bool>;

	extern public var replace_keycodes : Null<Bool>;

	extern public var script : Null<Bool>;

	extern public var silent : Null<Bool>;

	extern public var unique : Null<Bool>;

}