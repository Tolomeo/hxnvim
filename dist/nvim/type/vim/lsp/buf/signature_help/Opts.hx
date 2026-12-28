package nvim.type.vim.lsp.buf.signature_help;

@:structInit class Opts {
	extern public var _update_win : Null<Int>;

	/**
		
		 Adjusts placement relative to cursor.
		 - "auto": place window based on which side of the cursor has more lines
		 - "above": place the window above the cursor unless there are not enough lines
		   to display the full window height.
		 - "below": place the window below the cursor unless there are not enough lines
		   to display the full window height.
		 (default: `'auto'`)
	**/
	extern public var anchor_bias : Null<String>;

	/**
		override `border`
	**/
	extern public var border : Null<haxe.extern.EitherType<String, lua.Table<Int, haxe.extern.EitherType<String, lua.Table.AnyTable>>>>;

	/**
		
		 List of events that closes the floating window
	**/
	extern public var close_events : Null<lua.Table.AnyTable>;

	/**
		
		 If `true`, and if {focusable} is also `true`, focus an existing floating
		 window with the same {focus_id}
		 (default: `true`)
	**/
	extern public var focus : Null<Bool>;

	/**
		
		 If a popup with this id is opened, then focus it
	**/
	extern public var focus_id : Null<String>;

	/**
		
		 Make float focusable.
		 (default: `true`)
	**/
	extern public var focusable : Null<Bool>;

	/**
		
		 Height of floating window
	**/
	extern public var height : Null<Int>;

	/**
		
		 Maximal height of floating window
	**/
	extern public var max_height : Null<Int>;

	/**
		
		 Maximal width of floating window
	**/
	extern public var max_width : Null<Int>;

	/**
		
		 offset to add to `col`
	**/
	extern public var offset_x : Null<Int>;

	/**
		
		 offset to add to `row`
	**/
	extern public var offset_y : Null<Int>;

	/**
		
		 (default: `'cursor'`)
	**/
	extern public var relative : Null<String>;

	extern public var silent : Null<Bool>;

	extern public var title : Null<haxe.extern.EitherType<String, lua.Table<Int, lua.Table.AnyTable>>>;

	extern public var title_pos : Null<String>;

	/**
		
		 Width of floating window
	**/
	extern public var width : Null<Int>;

	/**
		
		 Wrap long lines
		 (default: `true`)
	**/
	extern public var wrap : Null<Bool>;

	/**
		
		 Character to wrap at for computing height when wrap is enabled
	**/
	extern public var wrap_at : Null<Int>;

	/**
		override `zindex`, defaults to 50
	**/
	extern public var zindex : Null<Int>;

}