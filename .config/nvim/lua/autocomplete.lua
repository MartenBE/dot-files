-- Insert mode in buffer.

vim.o.autocomplete = true
vim.o.completeopt = "menuone,popup,noinsert"
vim.o.complete = "o,.,w,b,u"

-- Dismiss the completion menu and insert a newline when pressing <CR> in insert mode.
vim.keymap.set("i", "<CR>", function()
    return vim.fn.pumvisible() == 1 and "<C-e><CR>" or "<CR>"
end, { expr = true, desc = "Dismiss completion, then newline" })

-- Command mode in CmdLine.

vim.o.wildoptions = "pum"
vim.o.wildmode = "noselect:lastused,full"

vim.api.nvim_create_autocmd("CmdlineChanged", {
    group = vim.api.nvim_create_augroup("CmdlineAutocomplete", { clear = true }),
    pattern = { ":", "/", "?" },
    callback = function()
        vim.fn.wildtrigger()
    end,
})
