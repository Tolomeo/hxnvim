package nvim.type.vim.treesitter.highlighter;

extern typedef Iter = (?end_line:Null<Int>, ?end_col:Null<Int>) -> nvim.helper.Multireturn<Int, nvim.type.TSNode, nvim.type.vim.treesitter.query.TSMetadata, nvim.type.TSQueryMatch, nvim.type.TSTree, nvim.helper.Nothing>;