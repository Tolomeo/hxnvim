package nvim.type.vim.api.keyset;

@:structInit class CreateAutocmd {
	@:optional
	extern public var buf : Null<Int>;

	@:optional
	extern public var buffer : Null<Int>;

	@:optional
	extern public var callback : Null<haxe.extern.EitherType<String, (args:nvim.type.vim.api.keyset.create_autocmd.CallbackArgs) -> Null<Bool>>>;

	@:optional
	extern public var command : Null<String>;

	@:optional
	extern public var desc : Null<String>;

	@:optional
	extern public var group : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var nested : Null<Bool>;

	@:optional
	extern public var once : Null<Bool>;

	@:optional
	extern public var pattern : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

}