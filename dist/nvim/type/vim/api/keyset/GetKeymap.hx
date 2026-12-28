package nvim.type.vim.api.keyset;

@:structInit class GetKeymap {
	extern public var abbr : Null<Int>;

	extern public var buf : Null<Int>;

	extern public var callback : Null<haxe.Constraints.Function>;

	extern public var desc : Null<String>;

	extern public var expr : Null<Int>;

	extern public var lhs : Null<String>;

	extern public var lhsraw : Null<String>;

	extern public var lhsrawalt : Null<String>;

	extern public var lnum : Null<Int>;

	extern public var mode : Null<String>;

	extern public var mode_bits : Null<Int>;

	extern public var noremap : Null<Int>;

	extern public var nowait : Null<Int>;

	extern public var rhs : Null<String>;

	extern public var script : Null<Int>;

	extern public var scriptversion : Null<Int>;

	extern public var sid : Null<Int>;

	extern public var silent : Null<Int>;

}