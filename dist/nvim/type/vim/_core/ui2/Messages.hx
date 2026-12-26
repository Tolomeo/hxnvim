package nvim.type.vim._core.ui2;

/**
	 Cmdline message window. Used for regular messages with cfg.msg.target == 'cmd'.
	 Also contains 'ruler', 'showcmd' and search_cmd/count messages as virt_text.
	 Messages that don't fit the 'cmdheight' are first shown in an expanded cmdline.
	 Otherwise, or after an expanded cmdline is closed upon the first keypress, the
	 cmdline contains the messages with spilled and duplicate lines indicators.
**/
@:structInit class Cmd {
	/**
		List of visible messages.
	**/
	extern public var ids : lua.Table<haxe.extern.EitherType<String, Int>, nvim.type.Msg>;

	/**
		 Crop text to start column of 'last' virt_text.
	**/
	extern public var last_col : Int;

	/**
		 Time an error was printed that should not be overwritten.
	**/
	extern public var last_emsg : Int;

	/**
		 Last row of message to distinguish for placing virt_text.
	**/
	extern public var msg_row : Int;

}

/**
	 Message window. Used for regular messages with cfg.msg.target == 'msg'.
	 Automatically resizes to the text dimensions up to a point, at which point
	 only the most recent messages will fit and be shown. A timer is started for
	 each message whose callback will remove the message from the window again.
**/
@:structInit class Msg {
	/**
		List of visible messages.
	**/
	extern public var ids : lua.Table<haxe.extern.EitherType<String, Int>, nvim.type.Msg>;

	/**
		 Current width of the message window.
	**/
	extern public var width : Int;

}

/**
	Table of mark IDs.
**/
@:structInit class Ids {
	@:optional
	extern public var 'bot'|'last'|'msg'|'top' : Null<Int>;

}

@:structInit class Idx {
	extern public var cmd : Int;

	extern public var dupe : Int;

	extern public var mode : Int;

	extern public var ruler : Int;

	extern public var search : Int;

	extern public var spill : Int;

}

/**
	 Stored virt_text state.
**/
@:structInit class Virt {
	/**
		[+x] bottom indicator in dialog window.
	**/
	extern public var bot : lua.Table<Int, nvim.type.MsgContent>;

	/**
		 Whether placement of 'last' virt_text is delayed.
	**/
	extern public var delayed : Bool;

	/**
		Table of mark IDs.
	**/
	extern public var ids : Ids;

	extern public var idx : Idx;

	/**
		status in last cmdline row.
	**/
	extern public var last : lua.Table<Int, nvim.type.MsgContent>;

	/**
		[(x)] indicators in msg window.
	**/
	extern public var msg : lua.Table<Int, nvim.type.MsgContent>;

	/**
		[+x] top indicator in dialog window.
	**/
	extern public var top : lua.Table<Int, nvim.type.MsgContent>;

}

@:structInit class Messages {
	/**
		 Cmdline message window. Used for regular messages with cfg.msg.target == 'cmd'.
		 Also contains 'ruler', 'showcmd' and search_cmd/count messages as virt_text.
		 Messages that don't fit the 'cmdheight' are first shown in an expanded cmdline.
		 Otherwise, or after an expanded cmdline is closed upon the first keypress, the
		 cmdline contains the messages with spilled and duplicate lines indicators.
	**/
	extern public var cmd : Cmd;

	/**
		vim.on_key namespace while cmdline is expanded.
	**/
	@:optional
	extern public var cmd_on_key : Null<Int>;

	/**
		vim.on_key namespace for paging in the dialog window.
	**/
	@:optional
	extern public var dialog_on_key : Null<Int>;

	/**
		 Number of times message is repeated.
	**/
	extern public var dupe : Int;

	/**
		 Move messages to expanded cmdline, dialog or pager to show in full.
	**/
	@:luaDotMethod
	extern public function expand_msg(src:Any, tgt:Any):Dynamic;

	/**
		 Message window. Used for regular messages with cfg.msg.target == 'msg'.
		 Automatically resizes to the text dimensions up to a point, at which point
		 only the most recent messages will fit and be shown. A timer is started for
		 each message whose callback will remove the message from the window again.
	**/
	extern public var msg : Msg;

	/**
		Clear currently visible messages.
	**/
	@:luaDotMethod
	extern public function msg_clear():Dynamic;

	@:native("msg_history_show")
	@:luaDotMethod
	private extern function __msg_history_show(entries:lua.Table<Int, nvim.type.MsgHistory>, prev_cmd:Bool):Dynamic;

	/**
		 Open the message history in the pager.
	**/
	inline public function msg_history_show(entries:Array<nvim.type.MsgHistory>, prev_cmd:Bool):Dynamic {
		final entries:nvim.helper.Native.LuaArray<nvim.type.MsgHistory> = entries;
		return __msg_history_show(entries, prev_cmd);
	}

	@:native("msg_ruler")
	@:luaDotMethod
	private extern function __msg_ruler(content:nvim.type.MsgContent):Dynamic;

	/**
		 Place the 'ruler' text in the cmdline window.
	**/
	inline public function msg_ruler(content:nvim.type.MsgContent):Dynamic {
		final content:nvim.helper.Native.LuaObject<nvim.type.MsgContent> = content;
		return __msg_ruler(content);
	}

	@:native("msg_show")
	@:luaDotMethod
	private extern function __msg_show(kind:String, content:nvim.type.MsgContent, replace_last:Bool, _:Any, append:Bool, id:haxe.extern.EitherType<String, Int>, trigger:String):Dynamic;

	inline public function msg_show(kind:String, content:nvim.type.MsgContent, replace_last:Bool, _:Any, append:Bool, id:haxe.extern.EitherType<String, Int>, trigger:String):Dynamic {
		final content:nvim.helper.Native.LuaObject<nvim.type.MsgContent> = content;
		return __msg_show(kind, content, replace_last, _, append, id, trigger);
	}

	@:native("msg_showcmd")
	@:luaDotMethod
	private extern function __msg_showcmd(content:nvim.type.MsgContent):Dynamic;

	/**
		 Place text from the 'showcmd' buffer in the cmdline.
	**/
	inline public function msg_showcmd(content:nvim.type.MsgContent):Dynamic {
		final content:nvim.helper.Native.LuaObject<nvim.type.MsgContent> = content;
		return __msg_showcmd(content);
	}

	@:native("msg_showmode")
	@:luaDotMethod
	private extern function __msg_showmode(content:nvim.type.MsgContent):Dynamic;

	/**
		 Place the mode text in the cmdline.
	**/
	inline public function msg_showmode(content:nvim.type.MsgContent):Dynamic {
		final content:nvim.helper.Native.LuaObject<nvim.type.MsgContent> = content;
		return __msg_showmode(content);
	}

	/**
		Message id of the previous message.
	**/
	extern public var prev_id : haxe.extern.EitherType<String, Int>;

	/**
		 Concatenated content of the previous message.
	**/
	extern public var prev_msg : String;

	/**
		 Adjust visibility and dimensions of the message windows after certain events.
		
		@*param* `tgt` — Target window to be positioned (nil for all).
		
		```lua
		tgt:
		    | 'cmd'
		    | 'dialog'
		    | 'msg'
		    | 'pager'
		```
	**/
	@:luaDotMethod
	extern public function set_pos(?tgt:String):Dynamic;

	@:native("show_msg")
	@:luaDotMethod
	private extern function __show_msg(tgt:String, kind:String, content:nvim.type.MsgContent, replace_last:Bool, append:Bool, id:haxe.extern.EitherType<String, Int>):Dynamic;

	/**
		```lua
		tgt:
		    | 'cmd'
		    | 'dialog'
		    | 'msg'
		    | 'pager'
		```
	**/
	inline public function show_msg(tgt:String, kind:String, content:nvim.type.MsgContent, replace_last:Bool, append:Bool, id:haxe.extern.EitherType<String, Int>):Dynamic {
		final content:nvim.helper.Native.LuaObject<nvim.type.MsgContent> = content;
		return __show_msg(tgt, kind, content, replace_last, append, id);
	}

	/**
		 Stored virt_text state.
	**/
	extern public var virt : Virt;

}