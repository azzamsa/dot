--- Ask before quitting yazi.
return {
	entry = function()
		local yes = ya.confirm {
			pos = { "center", w = 40, h = 7 },
			title = "Quit yazi?",
			body = "Press y to quit, n to cancel.",
		}
		if yes then
			ya.emit("quit", {})
		end
	end,
}
