return {
	"L3MON4D3/LuaSnip",
	event = { "BufReadPost", "BufWritePost", "BufNewFile" },
	version = "*",
	opts = {
		history = true,
		delete_check_events = "TextChanged",
	},
}
