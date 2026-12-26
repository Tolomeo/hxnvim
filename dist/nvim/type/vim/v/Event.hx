package nvim.type.vim.v;

@:structInit class Event {
	/**
		 Whether the event triggered during an aborting condition (e.g. |c_Esc| or
		 |c_CTRL-C| for |CmdlineLeave|).
	**/
	@:optional
	extern public var abort : Null<Bool>;

	/**
		See |channel-id|
	**/
	@:optional
	extern public var chan : Null<Int>;

	/**
		 Is |v:true| if the event fired while changing window  (or tab) on |DirChanged|.
	**/
	@:optional
	extern public var changed_window : Null<Bool>;

	/**
		Level of cmdline.
	**/
	@:optional
	extern public var cmdlevel : Null<Int>;

	/**
		Type of cmdline, |cmdline-char|.
	**/
	@:optional
	extern public var cmdtype : Null<String>;

	/**
		 Col count of popup menu on |CompleteChanged|, relative to screen.
	**/
	@:optional
	extern public var col : Null<Int>;

	/**
		See |complete_info_mode|
	**/
	@:optional
	extern public var complete_type : Null<String>;

	@:optional
	extern public var completed_item : Null<nvim.type.vim.v.CompletedItem>;

	/**
		Current working directory.
	**/
	@:optional
	extern public var cwd : Null<String>;

	/**
		 Current selected complete item on |CompleteChanged|, Is `{}` when no
		 complete item selected.
	**/
	@:optional
	extern public var height : Null<Int>;

	/**
		Motion is |inclusive|, else exclusive.
	**/
	@:optional
	extern public var inclusive : Null<Bool>;

	/**
		Dict of arbitrary event data.
	**/
	@:optional
	extern public var info : Null<lua.Table.AnyTable>;

	/**
		 Current |operator|. Also set for Ex commands (unlike |v:operator|). For
		 example if |TextYankPost| is triggered by the |:yank| Ex command then
		 `v:event.operator` is "y".
	**/
	@:optional
	extern public var operator : Null<String>;

	/**
		Reason for completion being done. |CompleteDone|
	**/
	@:optional
	extern public var reason : Null<String>;

	/**
		 Text stored in the register as a |readfile()|-style list of lines.
	**/
	@:optional
	extern public var regcontents : Null<haxe.extern.EitherType<String, lua.Table<Int, String>>>;

	/**
		 Requested register (e.g "x" for "xyy) or the empty string for an unnamed operation.
	**/
	@:optional
	extern public var regname : Null<String>;

	/**
		Type of register as returned by |getregtype()|.
	**/
	@:optional
	extern public var regtype : Null<String>;

	/**
		Width of popup menu on |CompleteChanged|
	**/
	@:optional
	extern public var row : Null<Int>;

	/**
		Event-specific scope name.
	**/
	@:optional
	extern public var scope : Null<String>;

	/**
		 Is |v:true| if popup menu have scrollbar, or |v:false| if not.
	**/
	@:optional
	extern public var scrollbar : Null<Bool>;

	/**
		Total number of completion items on |CompleteChanged|.
	**/
	@:optional
	extern public var size : Null<Int>;

	/**
		Job status or exit code, -1 means "unknown". |TermClose|
	**/
	@:optional
	extern public var status : Null<Bool>;

	/**
		Selection is visual (as opposed to, e.g., via motion).
	**/
	@:optional
	extern public var visual : Null<Bool>;

	/**
		Height of popup menu on |CompleteChanged|
	**/
	@:optional
	extern public var width : Null<Int>;

	/**
		 List of window IDs that changed on |WinResized|
	**/
	@:optional
	extern public var windows : Null<lua.Table<Int, Int>>;

}