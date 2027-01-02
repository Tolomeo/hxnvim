package nvim.vim;

@:native("vim._watch") extern class Watch {
	/**
		 Types of events watchers will emit.
	**/
	static var FileChangeType : nvim.vim._watch.FileChangeType;

	@:native("inotify")
	private static function __inotify(path:String, ?opts:nvim.type.vim._watch.Opts, callback:nvim.type.vim._watch.Callback):() -> Dynamic;

	/**
		@*param* `path` — The path to watch. Must refer to a directory.
		
		@*param* `callback` — Callback for new events
		
		@*return* `cancel` — Stops the watcher
	**/
	inline static function inotify(path:String, ?opts:nvim.type.vim._watch.Opts, callback:nvim.type.vim._watch.Callback):() -> Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim._watch.Opts> = opts;
		final callback:nvim.helper.Native.LuaObject<nvim.type.vim._watch.Callback> = callback;
		return __inotify(path, opts, callback);
	}

	@:native("watch")
	private static function __watch(path:String, ?opts:nvim.type.vim._watch.watch.Opts, callback:nvim.type.vim._watch.Callback):() -> Dynamic;

	/**
		 Initializes and starts a |uv_fs_event_t|
		
		@*param* `path` — The path to watch
		
		@*param* `opts` — Additional options:
		
		      - uvflags (table|nil)
		                 Same flags as accepted by |uv.fs_event_start()|
		
		@*param* `callback` — Callback for new events
		
		@*return* `cancel` — Stops the watcher
	**/
	inline static function watch(path:String, ?opts:nvim.type.vim._watch.watch.Opts, callback:nvim.type.vim._watch.Callback):() -> Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim._watch.watch.Opts> = opts;
		final callback:nvim.helper.Native.LuaObject<nvim.type.vim._watch.Callback> = callback;
		return __watch(path, opts, callback);
	}

	@:native("watchdirs")
	private static function __watchdirs(path:String, ?opts:nvim.type.vim._watch.Opts, callback:nvim.type.vim._watch.Callback):() -> Dynamic;

	/**
		 Initializes and starts a |uv_fs_event_t| recursively watching every directory underneath the
		 directory at path.
		
		@*param* `path` — The path to watch. Must refer to a directory.
		
		@*param* `opts` — Additional options
		
		@*param* `callback` — Callback for new events
		
		@*return* `cancel` — Stops the watcher
	**/
	inline static function watchdirs(path:String, ?opts:nvim.type.vim._watch.Opts, callback:nvim.type.vim._watch.Callback):() -> Dynamic {
		final opts:nvim.helper.Native.LuaObject<nvim.type.vim._watch.Opts> = opts;
		final callback:nvim.helper.Native.LuaObject<nvim.type.vim._watch.Callback> = callback;
		return __watchdirs(path, opts, callback);
	}

}