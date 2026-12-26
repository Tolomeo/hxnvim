package nvim.type.uv.getnameinfo;

@:structInit class Address {
	@:optional
	extern public var family : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var ip : Null<String>;

	@:optional
	extern public var port : Null<Int>;

}