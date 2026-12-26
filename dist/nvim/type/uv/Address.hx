package nvim.type.uv;

@:structInit class Address {
	extern public var addr : String;

	@:optional
	extern public var canonname : Null<String>;

	extern public var family : String;

	@:optional
	extern public var port : Null<Int>;

	extern public var protocol : String;

	extern public var socktype : String;

}