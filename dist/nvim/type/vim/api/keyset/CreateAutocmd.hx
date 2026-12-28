package nvim.type.vim.api.keyset;

@:structInit class CreateAutocmd {
	extern public var buf : Null<Int>;

	extern public var buffer : Null<Int>;

	extern public var callback : Null<haxe.extern.EitherType<String, (args:nvim.type.vim.api.keyset.create_autocmd.CallbackArgs) -> Null<Bool>>>;

	extern public var command : Null<String>;

	extern public var desc : Null<String>;

	extern public var group : Null<haxe.extern.EitherType<String, Int>>;

	extern public var nested : Null<Bool>;

	extern public var once : Null<Bool>;

	extern public var pattern : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

}