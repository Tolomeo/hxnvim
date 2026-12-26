package nvim.type.lsp;

extern typedef NotebookDocumentFilter = haxe.extern.EitherType<nvim.type.lsp.NotebookDocumentFilterNotebookType, haxe.extern.EitherType<nvim.type.lsp.NotebookDocumentFilterPattern, nvim.type.lsp.NotebookDocumentFilterScheme>>;