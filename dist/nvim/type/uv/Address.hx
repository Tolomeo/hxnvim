package nvim.type.uv;

@:structInit class Address {
	extern public var addr : String;

	extern public var canonname : Null<String>;

	extern public var family : String;

	extern public var port : Null<Int>;

	extern public var protocol : String;

	extern public var socktype : String;

}