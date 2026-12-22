package nvim.vim.lsp;

@:native("vim.lsp.util") extern class Util {
	@:native("_cancel_requests")
	private static function ___cancel_requests(?filter:nvim.type.vim.lsp.util._cancel_requests.Filter):Dynamic;

	/**
		 Cancel all {filter}ed requests.
	**/
	inline static function _cancel_requests(?filter:nvim.type.vim.lsp.util._cancel_requests.Filter):Dynamic {
		final filter:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.util._cancel_requests.Filter> = filter;
		return ___cancel_requests(filter);
	}

	@:native("_get_line_byte_from_position")
	private static function ___get_line_byte_from_position(bufnr:Any, position:nvim.type.lsp.Position, position_encoding:String):Int;

	inline static function _get_line_byte_from_position(bufnr:Any, position:nvim.type.lsp.Position, position_encoding:String):Int {
		final position:nvim.helper.Native.LuaObject<nvim.type.lsp.Position> = position;
		return ___get_line_byte_from_position(bufnr, position, position_encoding);
	}

	/**
		 Utility function for getting the encoding of the first LSP client on the given buffer.
		
		@*param* `bufnr` — buffer handle or 0 for current, defaults to current
		
		@*return* `encoding` — first client if there is one, nil otherwise
		
		```lua
		encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
	**/
	@:deprecated
	static function _get_offset_encoding(bufnr:Int):String;

	@:native("_make_floating_popup_size")
	private static function ___make_floating_popup_size(contents:lua.Table<Int, String>, ?opts:nvim.type.vim.lsp.util.open_floating_preview.Opts):nvim.helper.Multireturn<Int, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Computes size of float needed to show contents (with optional wrapping)
		
		@*param* `contents` — of lines to show in window
		
		@*return* `width` — size of float
		
		@*return* `height` — size of float
	**/
	inline static function _make_floating_popup_size(contents:Array<String>, ?opts:nvim.type.vim.lsp.util.open_floating_preview.Opts):nvim.helper.Multireturn.Return2<Int, Int> {
		final contents:nvim.helper.Native.LuaArray<String> = contents;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.util.open_floating_preview.Opts> = opts;
		return ___make_floating_popup_size(contents, opts);
	}

	/**
		 Converts line range (0-based, end-inclusive) to lsp range,
		 handles absence of a trailing newline
		
		
		```lua
		position_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
	**/
	static function _make_line_range_params(bufnr:Int, start_line:Int, end_line:Int, position_encoding:String):nvim.type.lsp.Range;

	@:native("_normalize_markdown")
	private static function ___normalize_markdown(contents:lua.Table<Int, String>, ?opts:nvim.type.vim.lsp.util._normalize_markdown.Opts):lua.Table<Int, String>;

	/**
		 Normalizes Markdown input to a canonical form.
		
		 The returned Markdown adheres to the GitHub Flavored Markdown (GFM)
		 specification, as required by the LSP.
		
		 The following transformations are made:
		
		   1. Carriage returns ('\r') and empty lines at the beginning and end are removed
		   2. Successive empty lines are collapsed into a single empty line
		   3. Thematic breaks are expanded to the given width
		
		@*return* `table` — of lines containing normalized Markdown
		
		See:
		  * ~https~ ://microsoft.github.io/language-server-protocol/specifications/lsp/3.17/specification/#markupContent
		  * ~https~ ://github.github.com/gfm
	**/
	inline static function _normalize_markdown(contents:Array<String>, ?opts:nvim.type.vim.lsp.util._normalize_markdown.Opts):lua.Table<Int, String> {
		final contents:nvim.helper.Native.LuaArray<String> = contents;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.util._normalize_markdown.Opts> = opts;
		return ___normalize_markdown(contents, opts);
	}

	@:native("apply_text_document_edit")
	private static function __apply_text_document_edit(text_document_edit:nvim.type.lsp.TextDocumentEdit, ?index:Int, ?position_encoding:String, ?change_annotations:lua.Table.AnyTable):Dynamic;

	/**
		 Applies a `TextDocumentEdit`, which is a list of changes to a single
		 document.
		
		@*param* `index` — : Optional index of the edit, if from a list of edits (or nil, if not from a list)
		
		```lua
		position_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
		
		See: ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#textDocumentEdit
	**/
	inline static function apply_text_document_edit(text_document_edit:nvim.type.lsp.TextDocumentEdit, ?index:Int, ?position_encoding:String, ?change_annotations:lua.Table.AnyTable):Dynamic {
		final text_document_edit:nvim.helper.Native.LuaObject<nvim.type.lsp.TextDocumentEdit> = text_document_edit;
		final change_annotations:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = change_annotations;
		return __apply_text_document_edit(text_document_edit, index, position_encoding, change_annotations);
	}

	@:native("apply_text_edits")
	private static function __apply_text_edits(text_edits:lua.Table<Int, haxe.extern.EitherType<nvim.type.lsp.AnnotatedTextEdit, nvim.type.lsp.TextEdit>>, bufnr:Int, position_encoding:String, ?change_annotations:lua.Table.AnyTable):Dynamic;

	/**
		 Applies a list of text edits to a buffer. Note: this mutates `text_edits` (sorts in-place and
		 adds `_index` fields).
		
		@*param* `bufnr` — Buffer id
		
		```lua
		position_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
		
		See: ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#textEdit
	**/
	inline static function apply_text_edits(text_edits:Array<haxe.extern.EitherType<nvim.type.lsp.AnnotatedTextEdit, nvim.type.lsp.TextEdit>>, bufnr:Int, position_encoding:String, ?change_annotations:lua.Table.AnyTable):Dynamic {
		final text_edits:nvim.helper.Native.LuaArray<haxe.extern.EitherType<nvim.type.lsp.AnnotatedTextEdit, nvim.type.lsp.TextEdit>> = text_edits;
		final change_annotations:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = change_annotations;
		return __apply_text_edits(text_edits, bufnr, position_encoding, change_annotations);
	}

	@:native("apply_workspace_edit")
	private static function __apply_workspace_edit(workspace_edit:nvim.type.lsp.WorkspaceEdit, position_encoding:String):Dynamic;

	/**
		 Applies a `WorkspaceEdit`.
		
		@*param* `position_encoding` — (required)
		
		```lua
		position_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
		
		See: ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#workspace_applyEdit
	**/
	inline static function apply_workspace_edit(workspace_edit:nvim.type.lsp.WorkspaceEdit, position_encoding:String):Dynamic {
		final workspace_edit:nvim.helper.Native.LuaObject<nvim.type.lsp.WorkspaceEdit> = workspace_edit;
		return __apply_workspace_edit(workspace_edit, position_encoding);
	}

	/**
		 Removes document highlights from a buffer.
		
		@*param* `bufnr` — Buffer id
	**/
	static function buf_clear_references(?bufnr:Int):Dynamic;

	@:native("buf_highlight_references")
	private static function __buf_highlight_references(bufnr:Int, references:lua.Table<Int, nvim.type.lsp.DocumentHighlight>, position_encoding:String):Dynamic;

	/**
		 Shows a list of document highlights for a certain buffer.
		
		@*param* `bufnr` — Buffer id
		
		@*param* `references` — objects to highlight
		
		```lua
		position_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
		
		See: ~https~ ://microsoft.github.io/language-server-protocol/specification/#textDocumentContentChangeEvent
	**/
	inline static function buf_highlight_references(bufnr:Int, references:Array<nvim.type.lsp.DocumentHighlight>, position_encoding:String):Dynamic {
		final references:nvim.helper.Native.LuaArray<nvim.type.lsp.DocumentHighlight> = references;
		return __buf_highlight_references(bufnr, references, position_encoding);
	}

	static var buf_versions : lua.Table.AnyTable;

	/**
		 Returns the UTF-32 and UTF-16 offsets for a position in a certain buffer.
		
		@*param* `buf` — buffer number (0 for current)
		
		@*param* `row` — 0-indexed line
		
		@*param* `col` — 0-indexed byte offset in line
		
		                        defaults to `offset_encoding` of first client of `buf`
		
		@*return* — `offset_encoding` index of the character in line {row} column {col} in buffer {buf}
		
		```lua
		offset_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
	**/
	static function character_offset(buf:Int, row:Int, col:Int, ?offset_encoding:String):Int;

	@:native("convert_input_to_markdown_lines")
	private static function __convert_input_to_markdown_lines(input:haxe.extern.EitherType<nvim.type.lsp.MarkedString, haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.MarkedString>, nvim.type.lsp.MarkupContent>>, ?contents:lua.Table<Int, String>):lua.Table<Int, String>;

	/**
		 Converts any of `MarkedString` | `MarkedString[]` | `MarkupContent` into
		 a list of lines containing valid markdown. Useful to populate the hover
		 window for `textDocument/hover`, for parsing the result of
		 `textDocument/signatureHelp`, and potentially others.
		
		 Note that if the input is of type `MarkupContent` and its kind is `plaintext`,
		 then the corresponding value is returned without further modifications.
		
		@*param* `contents` — List of strings to extend with converted lines. Defaults to {}.
		
		@*return* `extended` — with lines of converted markdown.
		
		See: ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#textDocument_hover
	**/
	inline static function convert_input_to_markdown_lines(input:haxe.extern.EitherType<nvim.type.lsp.MarkedString, haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.MarkedString>, nvim.type.lsp.MarkupContent>>, ?contents:Array<String>):lua.Table<Int, String> {
		final contents:nvim.helper.Native.LuaArray<String> = contents;
		return __convert_input_to_markdown_lines(input, contents);
	}

	@:native("convert_signature_help_to_markdown_lines")
	private static function __convert_signature_help_to_markdown_lines(signature_help:nvim.type.lsp.SignatureHelp, ?ft:String, ?triggers:lua.Table<Int, String>):nvim.helper.Multireturn<Null<lua.Table<Int, String>>, Null<nvim.type.Range4>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Converts `textDocument/signatureHelp` response to markdown lines.
		
		@*param* `signature_help` — Response of `textDocument/SignatureHelp`
		
		@*param* `ft` — filetype that will be use as the `lang` for the label markdown code block
		
		@*param* `triggers` — list of trigger characters from the lsp server. used to better determine parameter offsets
		
		@*return* — lines of converted markdown.
		
		@*return* — highlight range for the active parameter
		
		See: ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#textDocument_signatureHelp
	**/
	inline static function convert_signature_help_to_markdown_lines(signature_help:nvim.type.lsp.SignatureHelp, ?ft:String, ?triggers:Array<String>):nvim.helper.Multireturn.Return2<Null<lua.Table<Int, String>>, Null<nvim.type.Range4>> {
		final signature_help:nvim.helper.Native.LuaObject<nvim.type.lsp.SignatureHelp> = signature_help;
		final triggers:nvim.helper.Native.LuaArray<String> = triggers;
		return __convert_signature_help_to_markdown_lines(signature_help, ft, triggers);
	}

	/**
		 Returns indentation size.
		
		@*param* `bufnr` — : Buffer handle, defaults to current
		
		@*return* `indentation` — size
	**/
	static function get_effective_tabstop(?bufnr:Int):Int;

	/**
		 Jumps to a location.
		
		@*param* `reuse_win` — Jump to existing window if buffer is already open.
		
		@*return* — `true` if the jump succeeded
		
		```lua
		position_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
	**/
	@:deprecated
	static function jump_to_location(location:haxe.extern.EitherType<nvim.type.lsp.Location, nvim.type.lsp.LocationLink>, ?position_encoding:String, ?reuse_win:Bool):Bool;

	/**
		 Returns the items with the byte position calculated correctly and in sorted
		 order, for display in quickfix and location lists.
		
		 The `user_data` field of each resulting item will contain the original
		 `Location` or `LocationLink` it was computed from.
		
		 The result can be passed to the {list} argument of |setqflist()| or
		 |setloclist()|.
		
		                         default to first client of buffer
		
		@*return* — See |setqflist()| for the format
		
		```lua
		position_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
	**/
	static function locations_to_items(locations:haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.LocationLink>, lua.Table<Int, nvim.type.lsp.Location>>, ?position_encoding:String):lua.Table<Int, nvim.type.vim.quickfix.Entry>;

	@:native("lookup_section")
	private static function __lookup_section(settings:lua.Table.AnyTable, section:String):haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table.AnyTable, nvim.type.vim.NIL>>;

	/**
		 Helper function to return nested values in language server settings
		
		@*param* `settings` — language server settings
		
		@*param* `section` — indicating the field of the settings table
		
		@*return* `The` — value of settings accessed via section. `vim.NIL` if not found.
	**/
	@:deprecated
	inline static function lookup_section(settings:lua.Table.AnyTable, section:String):haxe.extern.EitherType<String, haxe.extern.EitherType<lua.Table.AnyTable, nvim.type.vim.NIL>> {
		final settings:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = settings;
		return __lookup_section(settings, section);
	}

	@:native("make_floating_popup_options")
	private static function __make_floating_popup_options(width:Int, height:Int, ?opts:nvim.type.vim.lsp.util.open_floating_preview.Opts):nvim.type.vim.api.keyset.WinConfig;

	/**
		 Creates a table with sensible default options for a floating window. The
		 table can be passed to |nvim_open_win()|.
		
		@*param* `width` — window width (in character cells)
		
		@*param* `height` — window height (in character cells)
	**/
	inline static function make_floating_popup_options(width:Int, height:Int, ?opts:nvim.type.vim.lsp.util.open_floating_preview.Opts):nvim.type.vim.api.keyset.WinConfig {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.util.open_floating_preview.Opts> = opts;
		return __make_floating_popup_options(width, height, opts);
	}

	@:native("make_formatting_params")
	private static function __make_formatting_params(?options:nvim.type.lsp.FormattingOptions):nvim.type.lsp.DocumentFormattingParams;

	/**
		 Creates a `DocumentFormattingParams` object for the current buffer and cursor position.
		
		@*param* `options` — with valid `FormattingOptions` entries
		
		See: ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#textDocument_formatting
	**/
	inline static function make_formatting_params(?options:nvim.type.lsp.FormattingOptions):nvim.type.lsp.DocumentFormattingParams {
		final options:nvim.helper.Native.LuaObject<nvim.type.lsp.FormattingOptions> = options;
		return __make_formatting_params(options);
	}

	@:native("make_given_range_params")
	private static function __make_given_range_params(?start_pos:{ var 1 : Int; var 2 : Int; }, ?end_pos:{ var 1 : Int; var 2 : Int; }, ?bufnr:Int, position_encoding:String):{ var textDocument : { var uri : nvim.type.lsp.DocumentUri; }; var range : nvim.type.lsp.Range; };

	/**
		 Using the given range in the current buffer, creates an object that
		 is similar to |vim.lsp.util.make_range_params()|.
		
		@*param* `start_pos` — {row,col} mark-indexed position.
		
		 Defaults to the start of the last visual selection.
		
		@*param* `end_pos` — {row,col} mark-indexed position.
		
		 Defaults to the end of the last visual selection.
		
		@*param* `bufnr` — buffer handle or 0 for current, defaults to current
		
		```lua
		position_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
	**/
	inline static function make_given_range_params(?start_pos:{ var 1 : Int; var 2 : Int; }, ?end_pos:{ var 1 : Int; var 2 : Int; }, ?bufnr:Int, position_encoding:String):{ var textDocument : { var uri : nvim.type.lsp.DocumentUri; }; var range : nvim.type.lsp.Range; } {
		final start_pos:nvim.helper.Native.LuaObject<{ var 1 : Int; var 2 : Int; }> = start_pos;
		final end_pos:nvim.helper.Native.LuaObject<{ var 1 : Int; var 2 : Int; }> = end_pos;
		return __make_given_range_params(start_pos, end_pos, bufnr, position_encoding);
	}

	/**
		 Creates a `TextDocumentPositionParams` object for the current buffer and cursor position.
		
		@*param* `win` — : |window-ID| or 0 for current, defaults to current
		
		```lua
		position_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
		
		See: ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#textDocumentPositionParams
	**/
	static function make_position_params(?win:Int, position_encoding:String):nvim.type.lsp.TextDocumentPositionParams;

	/**
		 Using the current position in the current buffer, creates an object that
		 can be used as a building block for several LSP requests, such as
		 `textDocument/codeAction`, `textDocument/colorPresentation`,
		 `textDocument/rangeFormatting`.
		
		@*param* `win` — : |window-ID| or 0 for current, defaults to current
		
		```lua
		position_encoding:
		    | "utf-8"
		    | "utf-16"
		    | "utf-32"
		```
	**/
	static function make_range_params(?win:Int, position_encoding:String):{ var textDocument : { var uri : nvim.type.lsp.DocumentUri; }; var range : nvim.type.lsp.Range; };

	/**
		 Creates a `TextDocumentIdentifier` object for the current buffer.
		
		@*param* `bufnr` — : Buffer handle, defaults to current
		
		See: ~https~ ://microsoft.github.io/language-server-protocol/specifications/specification-current/#textDocumentIdentifier
	**/
	static function make_text_document_params(?bufnr:Int):nvim.type.lsp.TextDocumentIdentifier;

	@:native("make_workspace_params")
	private static function __make_workspace_params(added:lua.Table<Int, nvim.type.lsp.WorkspaceFolder>, removed:lua.Table<Int, nvim.type.lsp.WorkspaceFolder>):nvim.type.lsp.DidChangeWorkspaceFoldersParams;

	/**
		 Create the workspace params
	**/
	inline static function make_workspace_params(added:Array<nvim.type.lsp.WorkspaceFolder>, removed:Array<nvim.type.lsp.WorkspaceFolder>):nvim.type.lsp.DidChangeWorkspaceFoldersParams {
		final added:nvim.helper.Native.LuaArray<nvim.type.lsp.WorkspaceFolder> = added;
		final removed:nvim.helper.Native.LuaArray<nvim.type.lsp.WorkspaceFolder> = removed;
		return __make_workspace_params(added, removed);
	}

	@:native("open_floating_preview")
	private static function __open_floating_preview(contents:lua.Table.AnyTable, syntax:String, ?opts:nvim.type.vim.lsp.util.open_floating_preview.Opts):nvim.helper.Multireturn<Int, Int, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Shows contents in a floating window.
		
		@*param* `contents` — of lines to show in window
		
		@*param* `syntax` — of syntax to set for opened buffer
		
		@*param* `opts` — with optional fields
		
		 (additional keys are filtered with |vim.lsp.util.make_floating_popup_options()|
		 before they are passed on to |nvim_open_win()|)
		
		@*return* `bufnr` — of newly created float window
		
		@*return* `winid` — of newly created float window preview window
	**/
	inline static function open_floating_preview(contents:lua.Table.AnyTable, syntax:String, ?opts:nvim.type.vim.lsp.util.open_floating_preview.Opts):nvim.helper.Multireturn.Return2<Int, Int> {
		final contents:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = contents;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.util.open_floating_preview.Opts> = opts;
		return __open_floating_preview(contents, syntax, opts);
	}

	@:native("preview_location")
	private static function __preview_location(location:haxe.extern.EitherType<nvim.type.lsp.Location, nvim.type.lsp.LocationLink>, ?opts:nvim.type.vim.lsp.util.open_floating_preview.Opts):nvim.helper.Multireturn<Null<Int>, Null<Int>, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing, nvim.helper.Nothing>;

	/**
		 Previews a location in a floating window
		
		 behavior depends on type of location:
		   - for Location, range is shown (e.g., function definition)
		   - for LocationLink, targetRange is shown (e.g., body of function definition)
		
		@*return* `buffer` — id of float window
		
		@*return* `window` — id of float window
	**/
	inline static function preview_location(location:haxe.extern.EitherType<nvim.type.lsp.Location, nvim.type.lsp.LocationLink>, ?opts:nvim.type.vim.lsp.util.open_floating_preview.Opts):nvim.helper.Multireturn.Return2<Null<Int>, Null<Int>> {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.util.open_floating_preview.Opts> = opts;
		return __preview_location(location, opts);
	}

	@:native("rename")
	private static function __rename(old_fname:String, new_fname:String, ?opts:nvim.type.vim.lsp.util.rename.Opts):Dynamic;

	/**
		 Rename old_fname to new_fname
		
		 Existing buffers are renamed as well, while maintaining their bufnr.
		
		 It deletes existing buffers that conflict with the renamed file name only when
		 * `opts` requests overwriting; or
		 * the conflicting buffers are not loaded, so that deleting them does not result in data loss.
		
		@*param* `opts` — Options:
	**/
	inline static function rename(old_fname:String, new_fname:String, ?opts:nvim.type.vim.lsp.util.rename.Opts):Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.util.rename.Opts> = opts;
		return __rename(old_fname, new_fname, opts);
	}

	@:native("set_lines")
	private static function __set_lines(lines:lua.Table<Int, String>, A:{ var 1 : Int; var 2 : Int; }, B:{ var 1 : Int; var 2 : Int; }, new_lines:lua.Table<Int, String>):lua.Table<Int, String>;

	/**
		 Replaces text in a range with new text.
		
		 CAUTION: Changes in-place!
		
		@*param* `lines` — Original list of strings
		
		@*param* `A` — Start position; a 2-tuple of {line,col} numbers
		
		@*param* `B` — End position; a 2-tuple {line,col} numbers
		
		@*param* `new_lines` — list of strings to replace the original
		
		@*return* `The` — modified {lines} object
	**/
	@:deprecated
	inline static function set_lines(lines:Array<String>, A:{ var 1 : Int; var 2 : Int; }, B:{ var 1 : Int; var 2 : Int; }, new_lines:Array<String>):lua.Table<Int, String> {
		final lines:nvim.helper.Native.LuaArray<String> = lines;
		final A:nvim.helper.Native.LuaObject<{ var 1 : Int; var 2 : Int; }> = A;
		final B:nvim.helper.Native.LuaObject<{ var 1 : Int; var 2 : Int; }> = B;
		final new_lines:nvim.helper.Native.LuaArray<String> = new_lines;
		return __set_lines(lines, A, B, new_lines);
	}

	@:native("show_document")
	private static function __show_document(location:haxe.extern.EitherType<nvim.type.lsp.Location, nvim.type.lsp.LocationLink>, ?position_encoding:String, ?opts:nvim.type.vim.lsp.util.show_document.Opts):Bool;

	/**
		 Shows document and optionally jumps to the location.
		
		@*return* — `true` if succeeded
		
		```lua
		position_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
	**/
	inline static function show_document(location:haxe.extern.EitherType<nvim.type.lsp.Location, nvim.type.lsp.LocationLink>, ?position_encoding:String, ?opts:nvim.type.vim.lsp.util.show_document.Opts):Bool {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.lsp.util.show_document.Opts> = opts;
		return __show_document(location, position_encoding, opts);
	}

	@:native("stylize_markdown")
	private static function __stylize_markdown(bufnr:Int, contents:lua.Table<Int, String>, ?opts:lua.Table.AnyTable):lua.Table.AnyTable;

	/**
		 Converts markdown into syntax highlighted regions by stripping the code
		 blocks and converting them into highlighted code.
		 This will by default insert a blank line separator after those code block
		 regions to improve readability.
		
		 This method configures the given buffer and returns the lines to set.
		
		 If you want to open a popup with fancy markdown, use `open_floating_preview` instead
		
		@*param* `contents` — of lines to show in window
		
		@*param* `opts` — with optional fields
		
		  - height    of floating window
		  - max_height maximal height of floating window
		  - max_width  maximal width of floating window
		  - separator insert separator after code block
		  - width     of floating window
		  - wrap_at   character to wrap at for computing height
		
		@*return* `stripped` — content
	**/
	@:deprecated
	inline static function stylize_markdown(bufnr:Int, contents:Array<String>, ?opts:lua.Table.AnyTable):lua.Table.AnyTable {
		final contents:nvim.helper.Native.LuaArray<String> = contents;
		final opts:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = opts;
		return __stylize_markdown(bufnr, contents, opts);
	}

	/**
		 Converts symbols to quickfix list items.
		
		@*param* `symbols` — list of symbols
		
		@*param* `bufnr` — buffer handle or 0 for current, defaults to current
		
		                         default to first client of buffer
		
		@*return* — See |setqflist()| for the format
		
		```lua
		position_encoding:
		    | 'utf-8'
		    | 'utf-16'
		    | 'utf-32'
		```
	**/
	static function symbols_to_items(symbols:haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.DocumentSymbol>, haxe.extern.EitherType<lua.Table<Int, nvim.type.lsp.SymbolInformation>, lua.Table<Int, nvim.type.lsp.WorkspaceSymbol>>>, ?bufnr:Int, ?position_encoding:String):lua.Table<Int, nvim.type.vim.quickfix.Entry>;

	@:native("trim_empty_lines")
	private static function __trim_empty_lines(lines:lua.Table.AnyTable):lua.Table.AnyTable;

	/**
		 Removes empty lines from the beginning and end.
		
		@*param* `lines` — list of lines to trim
		
		@*return* `trimmed` — list of lines
	**/
	@:deprecated
	inline static function trim_empty_lines(lines:lua.Table.AnyTable):lua.Table.AnyTable {
		final lines:nvim.helper.Native.LuaObject<lua.Table.AnyTable> = lines;
		return __trim_empty_lines(lines);
	}

	@:native("try_trim_markdown_code_blocks")
	private static function __try_trim_markdown_code_blocks(lines:lua.Table<Int, String>):String;

	/**
		 Accepts markdown lines and tries to reduce them to a filetype if they
		 comprise just a single code block.
		
		 CAUTION: Modifies the input in-place!
		
		@*param* `lines` — list of lines
		
		@*return* `filetype` — or "markdown" if it was unchanged.
	**/
	@:deprecated
	inline static function try_trim_markdown_code_blocks(lines:Array<String>):String {
		final lines:nvim.helper.Native.LuaArray<String> = lines;
		return __try_trim_markdown_code_blocks(lines);
	}

}