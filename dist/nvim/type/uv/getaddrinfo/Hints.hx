package nvim.type.uv.getaddrinfo;

@:structInit class Hints {
	extern public var addrconfig : Null<Bool>;

	extern public var all : Null<Bool>;

	extern public var canonname : Null<Bool>;

	extern public var family : Null<haxe.extern.EitherType<String, Int>>;

	extern public var numerichost : Null<Bool>;

	extern public var numericserv : Null<Bool>;

	extern public var passive : Null<Bool>;

	extern public var protocol : Null<haxe.extern.EitherType<String, Int>>;

	extern public var socktype : Null<haxe.extern.EitherType<String, Int>>;

	extern public var v4mapped : Null<Bool>;

}