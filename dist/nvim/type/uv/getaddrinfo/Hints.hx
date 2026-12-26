package nvim.type.uv.getaddrinfo;

@:structInit class Hints {
	@:optional
	extern public var addrconfig : Null<Bool>;

	@:optional
	extern public var all : Null<Bool>;

	@:optional
	extern public var canonname : Null<Bool>;

	@:optional
	extern public var family : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var numerichost : Null<Bool>;

	@:optional
	extern public var numericserv : Null<Bool>;

	@:optional
	extern public var passive : Null<Bool>;

	@:optional
	extern public var protocol : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var socktype : Null<haxe.extern.EitherType<String, Int>>;

	@:optional
	extern public var v4mapped : Null<Bool>;

}