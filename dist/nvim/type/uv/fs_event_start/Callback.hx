package nvim.type.uv.fs_event_start;

extern typedef Callback = (?err:String, filename:String, events:{ @:optional
	var change : Null<Bool>; @:optional
	var rename : Null<Bool>; }) -> Dynamic;