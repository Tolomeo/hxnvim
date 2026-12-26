package nvim.type.lsp;

@:structInit class DidChangeConfigurationRegistrationOptions {
	@:optional
	extern public var section : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

}