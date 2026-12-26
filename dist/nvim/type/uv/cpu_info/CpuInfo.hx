package nvim.type.uv.cpu_info;

@:structInit class CpuInfo {
	extern public var model : String;

	extern public var speed : Int;

	extern public var times : nvim.type.uv.cpu_info.cpu_info.Times;

}