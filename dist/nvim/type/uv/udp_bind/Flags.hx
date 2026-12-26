package nvim.type.uv.udp_bind;

@:structInit class Flags {
	@:optional
	extern public var ipv6only : Null<Bool>;

	@:optional
	extern public var linux_recverr : Null<Bool>;

	@:optional
	extern public var reuseaddr : Null<Bool>;

	@:optional
	extern public var reuseport : Null<Bool>;

}