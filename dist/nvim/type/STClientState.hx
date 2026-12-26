package nvim.type;

@:structInit class STClientState {
	extern public var active_range_request : nvim.type.STActiveRequest;

	extern public var active_request : nvim.type.STActiveRequest;

	extern public var current_result : nvim.type.STCurrentResult;

	extern public var has_full_result : Bool;

	extern public var namespace : Int;

	extern public var supports_delta : Bool;

	extern public var supports_range : Bool;

}