package nvim.type.vim.api.keyset;

@:structInit class Option {
	@:optional
	extern public var buf : Null<Int>;

	@:optional
	extern public var filetype : Null<String>;

	@:optional
	extern public var scope : Null<String>;

	@:optional
	extern public var win : Null<Int>;

}