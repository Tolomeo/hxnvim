package nvim.type.uv.udp_recv_start;

extern typedef Callback = (?err:String, ?data:String, ?addr:nvim.type.uv.udp_recv_start.callback.Addr, flags:{ @:optional
	var partial : Null<Bool>; @:optional
	var mmsg_chunk : Null<Bool>; }) -> Dynamic;