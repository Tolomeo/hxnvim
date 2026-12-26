package nvim.type.vim.api.keyset;

@:structInit class GetKeymap {
	@:optional
	extern public var abbr : Null<Int>;

	@:optional
	extern public var buf : Null<Int>;

	@:optional
	extern public var callback : Null<haxe.Constraints.Function>;

	@:optional
	extern public var desc : Null<String>;

	@:optional
	extern public var expr : Null<Int>;

	@:optional
	extern public var lhs : Null<String>;

	@:optional
	extern public var lhsraw : Null<String>;

	@:optional
	extern public var lhsrawalt : Null<String>;

	@:optional
	extern public var lnum : Null<Int>;

	@:optional
	extern public var mode : Null<String>;

	@:optional
	extern public var mode_bits : Null<Int>;

	@:optional
	extern public var noremap : Null<Int>;

	@:optional
	extern public var nowait : Null<Int>;

	@:optional
	extern public var rhs : Null<String>;

	@:optional
	extern public var script : Null<Int>;

	@:optional
	extern public var scriptversion : Null<Int>;

	@:optional
	extern public var sid : Null<Int>;

	@:optional
	extern public var silent : Null<Int>;

}