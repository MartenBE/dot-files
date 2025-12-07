return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "rcarriga/nvim-dap-ui",
        "theHamsta/nvim-dap-virtual-text",
        "nvim-neotest/nvim-nio",
    },
    config = function()
        local dap = require("dap")

        vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
        vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "Start/continue" })
        vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "Inspect" })
        vim.keymap.set("n", "<leader>dk", dap.terminate, { desc = "Kill" })

        vim.keymap.set("n", "<leader>dso", dap.step_over, { desc = "Step over" })
        vim.keymap.set("n", "<leader>dsi", dap.step_into, { desc = "Step into" })
        vim.keymap.set("n", "<leader>dsu", dap.step_out, { desc = "Step out" })
        vim.keymap.set("n", "<leader>dl", dap.run_last, { desc = "Run last" })

        local dapui = require("dapui")

        dap.listeners.before.attach.dapui_config = function()
            dapui.open()
        end

        dap.listeners.before.launch.dapui_config = function()
            dapui.open()
        end

        dap.listeners.before.event_terminated.dapui_config = function()
            dapui.close()
        end

        dap.listeners.before.event_exited.dapui_config = function()
            dapui.close()
        end

        vim.keymap.set("n", "<leader>duu", dapui.open, { desc = "Open debugger UI" })
        vim.keymap.set("n", "<leader>duc", dapui.close, { desc = "Close debugger UI" })
    end,
}
