package nvim.type.lsp;

@:structInit class ResponseError {
	extern public var code : Int;

	@:optional
	extern public var data : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<String, haxe.extern.EitherType<Float, haxe.extern.EitherType<lua.Table.AnyTable, lua.Table<Int, lua.Table.AnyTable>>>>>>;

	extern public var message : String;

}