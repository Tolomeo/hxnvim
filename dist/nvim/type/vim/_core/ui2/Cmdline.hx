package nvim.type.vim._core.ui2;

@:structInit class Cmdline {
	@:native("cmdline_block_append")
	@:luaDotMethod
	private extern function __cmdline_block_append(line:nvim.type.CmdContent):Dynamic;

	/**
		 Append line to a multiline cmdline.
	**/
	inline public function cmdline_block_append(line:nvim.type.CmdContent):Dynamic {
		final line:nvim.helper.Native.LuaObject<nvim.type.CmdContent> = line;
		return __cmdline_block_append(line);
	}

	/**
		 Clear cmdline buffer and leave the cmdline.
	**/
	@:luaDotMethod
	extern public function cmdline_block_hide():Dynamic;

	@:native("cmdline_block_show")
	@:luaDotMethod
	private extern function __cmdline_block_show(lines:lua.Table<Int, nvim.type.CmdContent>):Dynamic;

	/**
		 Set multi-line cmdline buffer text.
	**/
	inline public function cmdline_block_show(lines:Array<nvim.type.CmdContent>):Dynamic {
		final lines:nvim.helper.Native.LuaArray<nvim.type.CmdContent> = lines;
		return __cmdline_block_show(lines);
	}

	/**
		 Leaving the cmdline, restore 'cmdheight' and 'ruler'.
	**/
	@:luaDotMethod
	extern public function cmdline_hide(level:Int, abort:Bool):Dynamic;

	/**
		 Set the cmdline cursor position.
	**/
	@:luaDotMethod
	extern public function cmdline_pos(pos:Int):Dynamic;

	@:native("cmdline_show")
	@:luaDotMethod
	private extern function __cmdline_show(content:nvim.type.CmdContent, pos:Int, firstc:String, prompt:String, indent:Int, level:Int, hl_id:Int):Dynamic;

	/**
		 Set the cmdline buffer text and cursor position.
	**/
	inline public function cmdline_show(content:nvim.type.CmdContent, pos:Int, firstc:String, prompt:String, indent:Int, level:Int, hl_id:Int):Dynamic {
		final content:nvim.helper.Native.LuaObject<nvim.type.CmdContent> = content;
		return __cmdline_show(content, pos, firstc, prompt, indent, level, hl_id);
	}

	/**
		 Insert special character at cursor position.
	**/
	@:luaDotMethod
	extern public function cmdline_special_char(c:String, shift:Bool):Dynamic;

	/**
		 Whether a dialog window was opened.
	**/
	extern public var dialog : Bool;

	/**
		 Buffer row at which the current cmdline ends; messages appended here in block mode.
	**/
	extern public var erow : Int;

	/**
		 Non-zero for entered expanded cmdline, incremented for each message emitted as a result of entered command to move and open messages in the pager.
	**/
	extern public var expand : Int;

	/**
		 Current indent for block event.
	**/
	extern public var indent : Int;

	/**
		 Current cmdline level; 0 when inactive.
	**/
	extern public var level : Int;

	/**
		 Whether a prompt is active; route to dialog regardless of ui.cfg.msg.target.
	**/
	extern public var prompt : Bool;

	/**
		 Buffer row at which the current cmdline starts; > 0 in block mode.
	**/
	extern public var srow : Int;

	/**
		 wildmenumode() when not using the pum, dialog position adjusted when toggled.
	**/
	extern public var wmnumode : Int;

}