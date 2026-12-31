-- Normal Mode: Call the native Neovim commenting system directly
vim.keymap.set("n", "<C-/>", "gcc", { remap = true, desc = "Comment line" })
vim.keymap.set("n", "<C-_>", "gcc", { remap = true, desc = "Comment line fallback" })

-- Open Diagnostic Float
vim.keymap.set("n", "<leader>df", vim.diagnostic.open_float, {
    desc = "Open Diagnostic Float"
})

-- Copy Diagnostic Message
vim.keymap.set("n", "<leader>dy", function()
    local diagnostics = vim.diagnostic.get(0, {
        lnum = vim.fn.line(".") - 1
    })

    if #diagnostics == 0 then
        print("No diagnostic on this line")
        return
    end

    vim.fn.setreg("+", diagnostics[1].message)
    print("Diagnostic copied!")
end, {
    desc = "Copy Diagnostic"
})

-- Visual Mode: Call the native Neovim selection commenting system directly
vim.keymap.set("v", "<C-/>", "gc", { remap = true, desc = "Comment selection" })
vim.keymap.set("v", "<C-_>", "gc", { remap = true, desc = "Comment selection fallback" })
