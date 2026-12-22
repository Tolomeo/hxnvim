package nvim.vim;

@:native("vim.pack") extern class Pack {
	@:native("add")
	private static function __add(specs:lua.Table<Int, haxe.extern.EitherType<String, nvim.type.vim.pack.Spec>>, ?opts:nvim.type.vim.pack.keyset.Add):Dynamic;

	/**
		 Add plugin to current session
		
		 - For each specification check that plugin exists on disk in |vim.pack-directory|:
		     - If exists, check if its `src` is the same as input. If not - delete
		       immediately to clean install from the new source. Otherwise do nothing.
		     - If doesn't exist, install it by downloading from `src` into `name`
		       subdirectory (via partial blobless `git clone`) and update revision
		       to match `version` (via `git checkout`). Plugin will not be on disk if
		       any step resulted in an error.
		 - For each plugin execute |:packadd| (or customizable `load` function) making
		   it reachable by Nvim.
		
		 Notes:
		 - Installation is done in parallel, but waits for all to finish before
		   continuing next code execution.
		 - If plugin is already present on disk, there are no checks about its current revision.
		   The specified `version` can be not the one actually present on disk.
		   Execute |vim.pack.update()| to synchronize.
		 - Adding plugin second and more times during single session does nothing:
		   only the data from the first adding is registered.
		
		@*param* `specs` — List of plugin specifications. String item
		
		 is treated as `src`.
	**/
	inline static function add(specs:Array<haxe.extern.EitherType<String, nvim.type.vim.pack.Spec>>, ?opts:nvim.type.vim.pack.keyset.Add):Dynamic {
		final specs:nvim.helper.Native.LuaArray<haxe.extern.EitherType<String, nvim.type.vim.pack.Spec>> = specs;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.pack.keyset.Add> = opts;
		return __add(specs, opts);
	}

	@:native("del")
	private static function __del(names:lua.Table<Int, String>, ?opts:nvim.type.vim.pack.keyset.Del):Dynamic;

	/**
		 Remove plugins from disk
		
		@*param* `names` — List of plugin names to remove from disk. Must be managed
		
		 by |vim.pack|, not necessarily already added to current session.
	**/
	inline static function del(names:Array<String>, ?opts:nvim.type.vim.pack.keyset.Del):Dynamic {
		final names:nvim.helper.Native.LuaArray<String> = names;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.pack.keyset.Del> = opts;
		return __del(names, opts);
	}

	@:native("get")
	private static function __get(?names:lua.Table<Int, String>, ?opts:nvim.type.vim.pack.keyset.Get):lua.Table<Int, nvim.type.vim.pack.PlugData>;

	/**
		 Gets |vim.pack| plugin info, optionally filtered by `names`.
		
		@*param* `names` — List of plugin names. Default: all plugins managed by |vim.pack|.
	**/
	inline static function get(?names:Array<String>, ?opts:nvim.type.vim.pack.keyset.Get):lua.Table<Int, nvim.type.vim.pack.PlugData> {
		final names:nvim.helper.Native.LuaArray<String> = names;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.pack.keyset.Get> = opts;
		return __get(names, opts);
	}

	@:native("update")
	private static function __update(?names:lua.Table<Int, String>, ?opts:nvim.type.vim.pack.keyset.Update):Dynamic;

	/**
		 Update plugins
		
		 - Download new changes from source.
		 - Infer update info (current/target revisions, changelog, etc.).
		 - If `force` is `false` (default), show confirmation buffer.
		   If `force` is `true`, make updates right away.
		
		 Notes:
		 - Every actual update is logged in "nvim-pack.log" file inside "log" |standard-path|.
		 - It doesn't update source's default branch if it has changed (like from `master` to `main`).
		   To have `version = nil` point to a new default branch, re-install the plugin
		   (|vim.pack.del()| + |vim.pack.add()|).
		
		 Confirmation buffer ~
		
		 The goal of the confirmation buffer is to show update details for the user to read, confirm
		 (execute |:write|) or deny (execute |:quit|) the update.
		
		 Pending changes starting with `>` will be applied while the ones starting with `<` will be
		 reverted.
		
		 There are convenience buffer-local mappings:
		 - |]]| and |[[| to navigate through plugin sections.
		
		 Some features are provided via LSP:
		 - 'textDocument/documentSymbol' (`gO` via |lsp-defaults| or |vim.lsp.buf.document_symbol()|) -
		   show structure of the buffer.
		 - 'textDocument/hover' (`K` via |lsp-defaults| or |vim.lsp.buf.hover()|) - show more
		   information at cursor. Like details of particular pending change or newer tag.
		 - 'textDocument/codeAction' (`gra` via |lsp-defaults| or |vim.lsp.buf.code_action()|) - show
		   code actions relevant for "plugin at cursor". Like "delete" (if plugin is not active),
		   "update" or "skip updating" (if there are pending updates).
		
		@*param* `names` — List of plugin names to update. Must be managed
		
		 by |vim.pack|, not necessarily already added to current session.
		 Default: names of all plugins managed by |vim.pack|.
	**/
	inline static function update(?names:Array<String>, ?opts:nvim.type.vim.pack.keyset.Update):Dynamic {
		final names:nvim.helper.Native.LuaArray<String> = names;
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim.pack.keyset.Update> = opts;
		return __update(names, opts);
	}

}