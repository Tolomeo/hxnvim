package nvim.type.vim.fn.undotree;

@:structInit class Entry {
	/**
		
		 Alternate entry.  This is again a List of undo
		 blocks.  Each item may again have an "alt"
		 item.
	**/
	@:optional
	extern public var alt : Null<lua.Table<Int, nvim.type.vim.fn.undotree.Entry>>;

	/**
		
		 Only appears in the item that is the last one
		 that was undone.  This marks the current
		 position in the undo tree, the block that will
		 be used by a redo command.  When nothing was
		 undone after the last change this item will
		 not appear anywhere.
	**/
	@:optional
	extern public var curhead : Null<Int>;

	/**
		
		 Only appears in the item that is the last one
		 that was added.  This marks the last change
		 and where further changes will be added.
	**/
	@:optional
	extern public var newhead : Null<Int>;

	/**
		
		 Only appears on the last block before a file
		 write.  The number is the write count.  The
		 first write has number 1, the last one the
		 "save_last" mentioned above.
	**/
	@:optional
	extern public var save : Null<Int>;

	/**
		
		 Undo sequence number.  Same as what appears in
		 \|:undolist|.
	**/
	extern public var seq : Int;

	/**
		
		 Timestamp when the change happened.  Use
		 \|strftime()| to convert to something readable.
	**/
	extern public var time : Int;

}