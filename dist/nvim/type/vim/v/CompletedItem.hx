package nvim.type.vim.v;

@:structInit class CompletedItem {
	/**
		 abbreviation of "word"; when not empty it is used in the menu instead of "word"
	**/
	@:optional
	extern public var abbr : Null<String>;

	/**
		 an additional highlight group whose attributes are combined
		 with |hl-PmenuSel| and |hl-Pmenu| or |hl-PmenuMatchSel| and |hl-PmenuMatch|
		 highlight attributes in the popup menu to apply cterm and gui properties
		 (with higher priority) like strikethrough to the completion items abbreviation
	**/
	@:optional
	extern public var abbr_hlgroup : Null<String>;

	/**
		 when non-zero this match will be added even when an item with the same word
		 is already present.
	**/
	@:optional
	extern public var dup : Null<Int>;

	/**
		 when non-zero this match will be added even when it is an empty string
	**/
	@:optional
	extern public var empty : Null<Int>;

	/**
		 when non-zero, always treat this item to be equal when comparing. Which
		 means, "equal=1" disables filtering of this item.
	**/
	@:optional
	extern public var equal : Null<Int>;

	/**
		 when non-zero case is to be ignored when comparing items to be equal; when
		 omitted zero is used, thus items that only differ in case are added
	**/
	@:optional
	extern public var icase : Null<Int>;

	/**
		 more information about the item, can be displayed in a preview window
	**/
	@:optional
	extern public var info : Null<String>;

	/**
		single letter indicating the type of completion
	**/
	@:optional
	extern public var kind : Null<String>;

	/**
		 an additional highlight group specifically for setting the highlight
		 attributes of the completion kind. When this field is present, it will
		 override the |hl-PmenuKind| highlight group, allowing for the customization
		 of ctermfg and guifg properties for the completion kind
	**/
	@:optional
	extern public var kind_hlgroup : Null<String>;

	/**
		 extra text for the popup menu, displayed after "word" or "abbr"
	**/
	@:optional
	extern public var menu : Null<String>;

	/**
		 custom data which is associated with the item and available
		 in |v:completed_item|; it can be any type; defaults to an empty string
	**/
	@:optional
	extern public var user_data : Null<Any>;

	/**
		the text that will be inserted, mandatory
	**/
	@:optional
	extern public var word : Null<String>;

}