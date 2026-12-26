package nvim.type.vim.gsplit;

@:structInit class Opts {
	/**
		 @inlinedoc
		
		 Use `sep` literally (as in string.find).
	**/
	@:optional
	extern public var plain : Null<Bool>;

	/**
		
		 Discard empty segments at start and end of the sequence.
	**/
	@:optional
	extern public var trimempty : Null<Bool>;

}