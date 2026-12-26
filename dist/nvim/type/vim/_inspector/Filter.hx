package nvim.type.vim._inspector;

@:structInit class Filter {
	/**
		
		 Include extmarks. When `all`, then extmarks without a `hl_group` will also be included.
		 (default: true)
	**/
	extern public var extmarks : haxe.extern.EitherType<Bool, String>;

	/**
		
		 Include semantic token highlights.
		 (default: true)
	**/
	extern public var semantic_tokens : Bool;

	/**
		 @inlinedoc
		
		 Include syntax based highlight groups.
		 (default: `true`)
	**/
	extern public var syntax : Bool;

	/**
		
		 Include treesitter based highlight groups.
		 (default: `true`)
	**/
	extern public var treesitter : Bool;

}