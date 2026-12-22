package nvim.vim._watch;

/**
	 Types of events watchers will emit.
**/
@:native("vim._watch.FileChangeType") extern class FileChangeType {
	static var Created : nvim.type.vim._watch.FileChangeType;

	static var Changed : nvim.type.vim._watch.FileChangeType;

	static var Deleted : nvim.type.vim._watch.FileChangeType;

}