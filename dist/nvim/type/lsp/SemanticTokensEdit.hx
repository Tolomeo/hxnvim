package nvim.type.lsp;

@:structInit class SemanticTokensEdit {
	/**
		
		The elements to insert.
	**/
	@:optional
	extern public var data : Null<lua.Table<Int, nvim.type.Uinteger>>;

	/**
		
		The count of elements to remove.
	**/
	extern public var deleteCount : nvim.type.Uinteger;

	/**
		
		The start offset of the edit.
	**/
	extern public var start : nvim.type.Uinteger;

}