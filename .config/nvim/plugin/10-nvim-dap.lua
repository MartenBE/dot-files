vim.pack.add({ "https://github.com/mfussenegger/nvim-dap" })

-- Use colorscheme-defined groups directly: custom highlight groups get cleared
-- when the colorscheme reloads (auto-dark-mode switching 'background').
vim.fn.sign_define("DapBreakpoint", { text = " ", texthl = "DiagnosticSignError" })
vim.fn.sign_define("DapBreakpointCondition", { text = "", texthl = "DiagnosticSignWarn" })
vim.fn.sign_define("DapBreakpointRejected", { text = "", texthl = "DiagnosticSignError" })
vim.fn.sign_define("DapLogPoint", { text = "", texthl = "DiagnosticSignInfo" })
vim.fn.sign_define("DapStopped", { text = "󱋞 ", texthl = "DiagnosticSignHint", linehl = "debugPC" })

local dap = require("dap")

vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
vim.keymap.set("n", "<f5>", dap.continue, { desc = "Start/continue" })
vim.keymap.set("n", "<f9>", dap.step_over, { desc = "Step over" })
vim.keymap.set("n", "<f10>", dap.step_into, { desc = "Step into" })
vim.keymap.set("n", "<f11>", dap.step_out, { desc = "Step out" })
vim.keymap.set("n", "<leader>dl", dap.run_last, { desc = "Run last" })
vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "Inspect" })
vim.keymap.set("n", "<leader>dk", dap.terminate, { desc = "Kill" })

vim.pack.add({ src = "https://github.com/igorlfs/nvim-dap-view" })

require("dap-view").setup({
    auto_toggle = true,
    virtual_text = {
        enabled = true,
    },
    winbar = {
        controls = {
            enabled = true,
        },
        default_section = "scopes",
    },
})

-- Rust ----------------------------------------------------------------
--
-- https://www.reddit.com/r/neovim/comments/15vdbra/experimental_auto_find_rust_executables_for_dap/

local rust_executable_types = {
    TEST = "cargo build --tests --quiet --message-format=json",
    BIN = "cargo build --quiet --message-format=json",
}

local function run_build(types)
    local lines = vim.fn.systemlist(types)
    local output = table.concat(lines, "\n")
    local filename = output:match('^.*"executable":"(.*)",.*\n.*,"success":true}$')

    if filename == nil then
        return error("failed to build cargo project")
    end

    return filename
end

dap.adapters.lldb = {
    type = "executable",
    command = vim.fn.exepath("lldb-dap"),
    name = "lldb",
}

dap.configurations.rust = {
    {
        name = "Debug main",
        type = "lldb",
        request = "launch",
        program = function()
            return run_build(rust_executable_types.BIN)
        end,
        cwd = "${workspaceFolder}",
        stopOnEntry = false,
        showDisassembly = "never",
    },
    {
        name = "Debug test",
        type = "lldb",
        request = "launch",
        program = function()
            return run_build(rust_executable_types.TEST)
        end,
        cwd = "${workspaceFolder}",
        stopOnEntry = false,
        showDisassembly = "never",
    },
}
