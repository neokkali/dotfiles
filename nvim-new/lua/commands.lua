local function complete_packages(arg_lead)
	arg_lead = arg_lead or ""

	return vim.iter(vim.pack.get())
		:map(function(pack)
			return pack.spec.name
		end)
		:filter(function(name)
			return vim.startswith(name, arg_lead)
		end)
		:totable()
end

vim.api.nvim_create_user_command("PackUpdate", function(info)
	if #info.fargs ~= 0 then
		vim.pack.update(info.fargs, { force = info.bang })
	else
		local prompt = "Do you want to update ALL packages?"
		local choice = vim.fn.confirm(prompt, "&Yes\n&No", 2)

		if choice == 1 then
			vim.notify("Updating everything.", vim.log.levels.INFO)
			vim.pack.update(nil, { force = info.bang })
		else
			vim.notify("Update aborted.", vim.log.levels.WARN)
		end
	end
end, {
	desc = "Update packages",
	nargs = "*",
	bang = true,
	complete = complete_packages,
})

vim.api.nvim_create_user_command("PackDelete", function(info)
	vim.pack.del(info.fargs, { force = info.bang })
end, {
	desc = "Delete packages",
	nargs = "+",
	bang = true,
	complete = complete_packages,
})
