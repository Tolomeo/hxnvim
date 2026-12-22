package nvim.vim;

/**
	 Gets or sets global |options|. Like `:setglobal`. Invalid key is an error.
	
	 Note: unlike |vim.o|, this accesses the global option value and thus is mostly useful
	 with |global-local| options.
	
	 Example:
	
	 ```lua
	 vim.go.cmdheight = 4
	 print(vim.go.columns)
	 print(vim.go.bar)     -- error: invalid key
	 ```
**/
@:native("vim.go") extern class Go {
	static var ac : Bool;

	static var acd : Bool;

	static var acl : Int;

	static var act : Int;

	static var allowrevins : Bool;

	static var ambiwidth : String;

	static var ambw : String;

	static var ar : Bool;

	static var arabicshape : Bool;

	static var ari : Bool;

	static var arshape : Bool;

	static var autochdir : Bool;

	static var autocomplete : Bool;

	static var autocompletedelay : Int;

	static var autocompletetimeout : Int;

	static var autoread : Bool;

	static var autowrite : Bool;

	static var autowriteall : Bool;

	static var aw : Bool;

	static var awa : Bool;

	static var background : String;

	static var backspace : String;

	static var backup : Bool;

	static var backupcopy : String;

	static var backupdir : String;

	static var backupext : String;

	static var backupskip : String;

	static var bdir : String;

	static var belloff : String;

	static var bex : String;

	static var bg : String;

	static var bk : Bool;

	static var bkc : String;

	static var bo : String;

	static var breakat : String;

	static var brk : String;

	static var bs : String;

	static var bsk : String;

	static var casemap : String;

	static var cb : String;

	static var ccv : String;

	static var cd : String;

	static var cdh : Bool;

	static var cdhome : Bool;

	static var cdpath : String;

	static var cedit : String;

	static var cf : Bool;

	static var ch : Int;

	static var charconvert : String;

	static var chi : Int;

	static var chistory : Int;

	static var cia : String;

	static var clipboard : String;

	static var cmdheight : Int;

	static var cmdwinheight : Int;

	static var cmp : String;

	static var co : Int;

	static var columns : Int;

	static var completeitemalign : String;

	static var completeopt : String;

	static var completetimeout : Int;

	static var confirm : Bool;

	static var cot : String;

	static var cpo : String;

	static var cpoptions : String;

	static var cto : Int;

	static var cwh : Int;

	static var debug : String;

	static var deco : Bool;

	static var def : String;

	static var define : String;

	static var delcombine : Bool;

	static var dex : String;

	static var dg : Bool;

	static var dia : String;

	static var dict : String;

	static var dictionary : String;

	static var diffanchors : String;

	static var diffexpr : String;

	static var diffopt : String;

	static var digraph : Bool;

	static var dip : String;

	static var dir : String;

	static var directory : String;

	static var display : String;

	static var dy : String;

	static var ea : Bool;

	static var ead : String;

	static var eadirection : String;

	static var eb : Bool;

	static var ef : String;

	static var efm : String;

	static var ei : String;

	static var emo : Bool;

	static var emoji : Bool;

	static var enc : String;

	static var encoding : String;

	static var ep : String;

	static var equalalways : Bool;

	static var equalprg : String;

	static var errorbells : Bool;

	static var errorfile : String;

	static var errorformat : String;

	static var eventignore : String;

	static var ex : Bool;

	static var exrc : Bool;

	static var fcl : String;

	static var fcs : String;

	static var fdls : Int;

	static var fdo : String;

	static var fencs : String;

	static var ffs : String;

	static var ffu : String;

	static var fic : Bool;

	static var fileencodings : String;

	static var fileformats : String;

	static var fileignorecase : Bool;

	static var fillchars : String;

	static var findfunc : String;

	static var foldclose : String;

	static var foldlevelstart : Int;

	static var foldopen : String;

	static var formatprg : String;

	static var fp : String;

	static var fs : Bool;

	static var fsync : Bool;

	static var gcr : String;

	static var gfm : String;

	static var gfn : String;

	static var gfw : String;

	static var gp : String;

	static var grepformat : String;

	static var grepprg : String;

	static var guicursor : String;

	static var guifont : String;

	static var guifontwide : String;

	static var helpfile : String;

	static var helpheight : Int;

	static var helplang : String;

	static var hf : String;

	static var hh : Int;

	static var hi : Int;

	static var hid : Bool;

	static var hidden : Bool;

	static var history : Int;

	static var hlg : String;

	static var hls : Bool;

	static var hlsearch : Bool;

	static var ic : Bool;

	static var icm : String;

	static var icon : Bool;

	static var iconstring : String;

	static var ignorecase : Bool;

	static var inc : String;

	static var inccommand : String;

	static var include : String;

	static var incsearch : Bool;

	static var is : Bool;

	static var isf : String;

	static var isfname : String;

	static var isi : String;

	static var isident : String;

	static var isp : String;

	static var isprint : String;

	static var joinspaces : Bool;

	static var jop : String;

	static var js : Bool;

	static var jumpoptions : String;

	static var keymodel : String;

	static var keywordprg : String;

	static var km : String;

	static var kp : String;

	static var langmap : String;

	static var langmenu : String;

	static var langremap : Bool;

	static var laststatus : Int;

	static var lazyredraw : Bool;

	static var lcs : String;

	static var lines : Int;

	static var linespace : Int;

	static var lispwords : String;

	static var listchars : String;

	static var lm : String;

	static var lmap : String;

	static var loadplugins : Bool;

	static var lpl : Bool;

	static var lrm : Bool;

	static var ls : Int;

	static var lsp : Int;

	static var lw : String;

	static var lz : Bool;

	static var makeef : String;

	static var makeencoding : String;

	static var makeprg : String;

	static var mat : Int;

	static var matchtime : Int;

	static var maxfuncdepth : Int;

	static var maxmapdepth : Int;

	static var maxmempattern : Int;

	static var maxsearchcount : Int;

	static var mef : String;

	static var menc : String;

	static var menuitems : Int;

	static var messagesopt : String;

	static var mfd : Int;

	static var mh : Bool;

	static var mis : Int;

	static var mkspellmem : String;

	static var mle : Bool;

	static var mls : Int;

	static var mmd : Int;

	static var mmp : Int;

	static var modelineexpr : Bool;

	static var modelines : Int;

	static var mopt : String;

	static var more : Bool;

	static var mouse : String;

	static var mousef : Bool;

	static var mousefocus : Bool;

	static var mousehide : Bool;

	static var mousem : String;

	static var mousemev : Bool;

	static var mousemodel : String;

	static var mousemoveevent : Bool;

	static var mousescroll : String;

	static var mouset : Int;

	static var mousetime : Int;

	static var mp : String;

	static var msc : Int;

	static var msm : String;

	static var operatorfunc : String;

	static var opfunc : String;

	static var pa : String;

	static var packpath : String;

	static var para : String;

	static var paragraphs : String;

	static var patchexpr : String;

	static var patchmode : String;

	static var path : String;

	static var pb : Int;

	static var pex : String;

	static var ph : Int;

	static var pm : String;

	static var pmw : Int;

	static var pp : String;

	static var previewheight : Int;

	static var pumblend : Int;

	static var pumborder : String;

	static var pumheight : Int;

	static var pummaxwidth : Int;

	static var pumwidth : Int;

	static var pvh : Int;

	static var pw : Int;

	static var pyx : Int;

	static var pyxversion : Int;

	static var qftf : String;

	static var quickfixtextfunc : String;

	static var rdb : String;

	static var rdt : Int;

	static var re : Int;

	static var redrawdebug : String;

	static var redrawtime : Int;

	static var regexpengine : Int;

	static var report : Int;

	static var revins : Bool;

	static var ri : Bool;

	static var rtp : String;

	static var ru : Bool;

	static var ruf : String;

	static var ruler : Bool;

	static var rulerformat : String;

	static var runtimepath : String;

	static var sb : Bool;

	static var sbo : String;

	static var sbr : String;

	static var sc : Bool;

	static var scrolljump : Int;

	static var scrolloff : Int;

	static var scrollopt : String;

	static var scs : Bool;

	static var sd : String;

	static var sdf : String;

	static var sect : String;

	static var sections : String;

	static var sel : String;

	static var selection : String;

	static var selectmode : String;

	static var sessionoptions : String;

	static var sft : Bool;

	static var sh : String;

	static var shada : String;

	static var shadafile : String;

	static var shcf : String;

	static var shell : String;

	static var shellcmdflag : String;

	static var shellpipe : String;

	static var shellquote : String;

	static var shellredir : String;

	static var shellslash : Bool;

	static var shelltemp : Bool;

	static var shellxescape : String;

	static var shellxquote : String;

	static var shiftround : Bool;

	static var shm : String;

	static var shortmess : String;

	static var showbreak : String;

	static var showcmd : Bool;

	static var showcmdloc : String;

	static var showfulltag : Bool;

	static var showmatch : Bool;

	static var showmode : Bool;

	static var showtabline : Int;

	static var shq : String;

	static var sidescroll : Int;

	static var sidescrolloff : Int;

	static var siso : Int;

	static var sj : Int;

	static var slm : String;

	static var sloc : String;

	static var sm : Bool;

	static var smartcase : Bool;

	static var smarttab : Bool;

	static var smd : Bool;

	static var so : Int;

	static var sol : Bool;

	static var sp : String;

	static var spellsuggest : String;

	static var spk : String;

	static var splitbelow : Bool;

	static var splitkeep : String;

	static var splitright : Bool;

	static var spr : Bool;

	static var sps : String;

	static var sr : Bool;

	static var srr : String;

	static var ss : Int;

	static var ssl : Bool;

	static var ssop : String;

	static var sta : Bool;

	static var stal : Int;

	static var startofline : Bool;

	static var statusline : String;

	static var stl : String;

	static var stmp : Bool;

	static var su : String;

	static var suffixes : String;

	static var swb : String;

	static var switchbuf : String;

	static var sxe : String;

	static var sxq : String;

	static var tabclose : String;

	static var tabline : String;

	static var tabpagemax : Int;

	static var tag : String;

	static var tagbsearch : Bool;

	static var tagcase : String;

	static var taglength : Int;

	static var tagrelative : Bool;

	static var tags : String;

	static var tagstack : Bool;

	static var tal : String;

	static var tbidi : Bool;

	static var tbs : Bool;

	static var tc : String;

	static var tcl : String;

	static var termbidi : Bool;

	static var termguicolors : Bool;

	static var termpastefilter : String;

	static var termsync : Bool;

	static var tf : Bool;

	static var tgc : Bool;

	static var tgst : Bool;

	static var thesaurus : String;

	static var thesaurusfunc : String;

	static var tildeop : Bool;

	static var timeout : Bool;

	static var timeoutlen : Int;

	static var title : Bool;

	static var titlelen : Int;

	static var titleold : String;

	static var titlestring : String;

	static var tl : Int;

	static var tm : Int;

	static var to : Bool;

	static var top : Bool;

	static var tpf : String;

	static var tpm : Int;

	static var tr : Bool;

	static var tsr : String;

	static var tsrfu : String;

	static var ttimeout : Bool;

	static var ttimeoutlen : Int;

	static var ttm : Int;

	static var ttyfast : Bool;

	static var uc : Int;

	static var udir : String;

	static var ul : Int;

	static var undodir : String;

	static var undolevels : Int;

	static var undoreload : Int;

	static var updatecount : Int;

	static var updatetime : Int;

	static var ur : Int;

	static var ut : Int;

	static var vb : Bool;

	static var vbs : Int;

	static var vdir : String;

	static var ve : String;

	static var verbose : Int;

	static var verbosefile : String;

	static var vfile : String;

	static var viewdir : String;

	static var viewoptions : String;

	static var virtualedit : String;

	static var visualbell : Bool;

	static var vop : String;

	static var wa : Bool;

	static var wak : String;

	static var warn : Bool;

	static var wb : Bool;

	static var wbr : String;

	static var wc : Int;

	static var wcm : Int;

	static var wd : Int;

	static var wh : Int;

	static var whichwrap : String;

	static var wi : Int;

	static var wic : Bool;

	static var wig : String;

	static var wildchar : Int;

	static var wildcharm : Int;

	static var wildignore : String;

	static var wildignorecase : Bool;

	static var wildmenu : Bool;

	static var wildmode : String;

	static var wildoptions : String;

	static var wim : String;

	static var winaltkeys : String;

	static var winbar : String;

	static var winborder : String;

	static var window : Int;

	static var winheight : Int;

	static var winminheight : Int;

	static var winminwidth : Int;

	static var winwidth : Int;

	static var wiw : Int;

	static var wmh : Int;

	static var wmnu : Bool;

	static var wmw : Int;

	static var wop : String;

	static var wrapscan : Bool;

	static var write : Bool;

	static var writeany : Bool;

	static var writebackup : Bool;

	static var writedelay : Int;

	static var ws : Bool;

	static var ww : String;

}