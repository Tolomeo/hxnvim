package nvim.type.vim.diagnostic;

/**
	 Many of the configuration options below accept one of the following:
	 - `false`: Disable this feature
	 - `true`: Enable this feature, use default settings.
	 - `table`: Enable this feature with overrides. Use an empty table to use default values.
	 - `function`: Function with signature (namespace, bufnr) that returns any of the above.
**/
@:structInit class Opts {
	/**
		
		 Options for floating windows. See |vim.diagnostic.Opts.Float|.
	**/
	@:optional
	extern public var float : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<(?namespace:haxe.extern.EitherType<Int, lua.Table<Int, Int>>, bufnr:Int) -> nvim.type.vim.diagnostic.opts.Float, nvim.type.vim.diagnostic.opts.Float>>>;

	/**
		
		 Default values for |vim.diagnostic.jump()|. See |vim.diagnostic.Opts.Jump|.
	**/
	@:optional
	extern public var jump : Null<nvim.type.vim.diagnostic.opts.Jump>;

	/**
		
		 Sort diagnostics by severity. This affects the order in which signs,
		 virtual text, and highlights are displayed. When true, higher severities are
		 displayed before lower severities (e.g. ERROR is displayed before WARN).
		 Options:
		   - {reverse}? (boolean) Reverse sort order
		 (default: `false`)
	**/
	@:optional
	extern public var severity_sort : Null<haxe.extern.EitherType<Bool, { @:optional
	var reverse : Null<Bool>; }>>;

	/**
		
		 Use signs for diagnostics |diagnostic-signs|.
		 (default: `true`)
	**/
	@:optional
	extern public var signs : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<(namespace:Int, bufnr:Int) -> nvim.type.vim.diagnostic.opts.Signs, nvim.type.vim.diagnostic.opts.Signs>>>;

	/**
		
		 Options for the statusline component.
	**/
	@:optional
	extern public var status : Null<nvim.type.vim.diagnostic.opts.Status>;

	/**
		
		 Used to call attention to a diagnostic ("underline" is a misnomer).
		 Controls the |hl-DiagnosticUnnecessary| and |hl-DiagnosticDeprecated| highlights.
		 (default: `true`)
	**/
	@:optional
	extern public var underline : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<(namespace:Int, bufnr:Int) -> nvim.type.vim.diagnostic.opts.Underline, nvim.type.vim.diagnostic.opts.Underline>>>;

	/**
		
		 Update diagnostics in Insert mode
		 (if `false`, diagnostics are updated on |InsertLeave|)
		 (default: `false`)
	**/
	@:optional
	extern public var update_in_insert : Null<Bool>;

	/**
		
		 Use virtual lines for diagnostics.
		 (default: `false`)
	**/
	@:optional
	extern public var virtual_lines : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<(namespace:Int, bufnr:Int) -> nvim.type.vim.diagnostic.opts.VirtualLines, nvim.type.vim.diagnostic.opts.VirtualLines>>>;

	/**
		
		 Use virtual text for diagnostics. If multiple diagnostics are set for a
		 namespace, one prefix per diagnostic + the last diagnostic message are
		 shown.
		 (default: `false`)
	**/
	@:optional
	extern public var virtual_text : Null<haxe.extern.EitherType<Bool, haxe.extern.EitherType<(namespace:Int, bufnr:Int) -> nvim.type.vim.diagnostic.opts.VirtualText, nvim.type.vim.diagnostic.opts.VirtualText>>>;

}