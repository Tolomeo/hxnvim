package nvim.type.vim.diagnostic.opts;

@:structInit class Status {
	/**
		
		 Function that accepts a mapping of |diagnostic-severity| to the number of diagnostics of the
		 corresponding severity (only those having at least 1 diagnostic) and returns a 'statusline'
		 component. Highlights must be applied by the `format` function.
		 Example:
		 ```lua
		 local signs = {
		   [vim.diagnostic.severity.ERROR] = "A",
		   -- ...
		 }
		 local hl_map = {
		   [vim.diagnostic.severity.ERROR] = 'DiagnosticSignError',
		   -- ...
		 }
		 vim.diagnostic.config({
		   status = {
		     format = function(severity_counts)
		       local items = {}
		       for severity in ipairs(vim.diagnostic.severity) do
		         local count = severity_counts[severity] or 0
		         table.insert(items, ("%%#%s#%s %s"):format(hl_map[severity], signs[severity], count))
		       end
		       return table.concat(items, " ")
		     end
		   }
		 })
		 ```
	**/
	@:optional
	extern public var format : Null<(counts:lua.Table<nvim.type.vim.diagnostic.Severity, Int>) -> String>;

}