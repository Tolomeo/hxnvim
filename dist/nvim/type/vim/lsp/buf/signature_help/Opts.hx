package nvim.type.vim.lsp.buf.signature_help;

@:structInit class Opts {
	@:optional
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
	@:optional
	extern public var anchor_bias : Null<String>;

	/**
		override `border`
	**/
	@:optional
	extern public var border : Null<haxe.extern.EitherType<String, lua.Table<Int, haxe.extern.EitherType<String, lua.Table.AnyTable>>>>;

	/**
		
		 List of events that closes the floating window
	**/
	@:optional
	extern public var close_events : Null<lua.Table.AnyTable>;

	/**
		
		 If `true`, and if {focusable} is also `true`, focus an existing floating
		 window with the same {focus_id}
		 (default: `true`)
	**/
	@:optional
	extern public var focus : Null<Bool>;

	/**
		
		 If a popup with this id is opened, then focus it
	**/
	@:optional
	extern public var focus_id : Null<String>;

	/**
		
		 Make float focusable.
		 (default: `true`)
	**/
	@:optional
	extern public var focusable : Null<Bool>;

	/**
		
		 Height of floating window
	**/
	@:optional
	extern public var height : Null<Int>;

	/**
		
		 Maximal height of floating window
	**/
	@:optional
	extern public var max_height : Null<Int>;

	/**
		
		 Maximal width of floating window
	**/
	@:optional
	extern public var max_width : Null<Int>;

	/**
		
		 offset to add to `col`
	**/
	@:optional
	extern public var offset_x : Null<Int>;

	/**
		
		 offset to add to `row`
	**/
	@:optional
	extern public var offset_y : Null<Int>;

	/**
		
		 (default: `'cursor'`)
	**/
	@:optional
	extern public var relative : Null<String>;

	@:optional
	extern public var silent : Null<Bool>;

	@:optional
	extern public var title : Null<haxe.extern.EitherType<String, lua.Table<Int, lua.Table.AnyTable>>>;

	@:optional
	extern public var title_pos : Null<String>;

	/**
		
		 Width of floating window
	**/
	@:optional
	extern public var width : Null<Int>;

	/**
		
		 Wrap long lines
		 (default: `true`)
	**/
	@:optional
	extern public var wrap : Null<Bool>;

	/**
		
		 Character to wrap at for computing height when wrap is enabled
	**/
	@:optional
	extern public var wrap_at : Null<Int>;

	/**
		override `zindex`, defaults to 50
	**/
	@:optional
	extern public var zindex : Null<Int>;

}