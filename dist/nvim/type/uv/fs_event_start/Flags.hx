package nvim.type.uv.fs_event_start;

@:structInit class Flags {
	@:optional
	extern public var recursive : Null<Bool>;

	@:optional
	extern public var stat : Null<Bool>;

	@:optional
	extern public var watch_entry : Null<Bool>;

}