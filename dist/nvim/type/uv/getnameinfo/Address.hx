package nvim.type.uv.getnameinfo;

@:structInit class Address {
	extern public var family : Null<haxe.extern.EitherType<String, Int>>;

	extern public var ip : Null<String>;

	extern public var port : Null<Int>;

}