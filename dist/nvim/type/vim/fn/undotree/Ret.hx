package nvim.type.vim.fn.undotree;

@:structInit class Ret {
	/**
		
		 A list of dictionaries with information about
		 undo blocks.
	**/
	extern public var entries : lua.Table<Int, nvim.type.vim.fn.undotree.Entry>;

	/**
		
		 Number of the current position in the undo
		 tree.
	**/
	extern public var save_cur : Int;

	/**
		
		 Number of the last file write.  Zero when no
		 write yet.
	**/
	extern public var save_last : Int;

	/**
		
		 The sequence number of the current position in
		 the undo tree.  This differs from "seq_last"
		 when some changes were undone.
	**/
	extern public var seq_cur : Int;

	/**
		
		 The highest undo sequence number used.
	**/
	extern public var seq_last : Int;

	/**
		
		 Non-zero when the last undo block was synced.
		 This happens when waiting from input from the
		 user.  See |undo-blocks|.
	**/
	extern public var synced : Int;

	/**
		
		 Time last used for |:earlier| and related
		 commands.  Use |strftime()| to convert to
		 something readable.
	**/
	extern public var time_cur : Int;

}