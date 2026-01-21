function ColorMyPencils(color)
	color = color or "catppuccin-macchiato"
	vim.cmd.colorscheme(color)

	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

    vim.api.nvim_set_hl(0, "EndOfBuffer", { fg = "#456B58" })
    vim.api.nvim_set_hl(0, "LineNr", { fg = "#947FAD" })
    vim.api.nvim_set_hl(0, "LineNrAbove", { fg = "#805959" })
    vim.api.nvim_set_hl(0, "LineNrBelow", { fg = "#596B80" })
end

ColorMyPencils()
