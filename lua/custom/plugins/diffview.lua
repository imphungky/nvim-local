vim.pack.add {
  'https://github.com/esmuellert/codediff.nvim',
}

local codediff = require("codediff")

codediff.setup {
	explorer = {
		view_mode = "tree",
		width = 50,
		auto_open_on_cursor = true,
		line_stats = { enabled = true },
	},
	diff = {
		compact_context_lines = 8,
		compact_sync_folds = true,
	},
}

vim.keymap.set('n', '<leader>gd', function() codediff:open {
	layout = "side-by-side"
} end, { desc = 'Open CodeDiff' })



