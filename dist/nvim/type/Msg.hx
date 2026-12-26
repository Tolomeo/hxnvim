package nvim.type;

extern typedef Msg = {
	var extid : Int;
	@:optional
	var timer : Null<nvim.type.uv.UvTimerT>;
};