package nvim.type.uv.cpu_info.cpu_info;

@:structInit class Times {
	extern public var idle : Int;

	extern public var irq : Int;

	extern public var nice : Int;

	extern public var sys : Int;

	extern public var user : Int;

}