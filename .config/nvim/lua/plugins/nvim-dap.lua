return {
    "mfussenegger/nvim-dap",
    dependencies = {
        -- "rcarriga/nvim-dap-ui",
        "theHamsta/nvim-dap-virtual-text",
        "nvim-neotest/nvim-nio",
    },
    config = function()
        local signs = {
            DapBreakpoint = { text = " ", texthl = "SignColumn", linehl = "", numhl = "" },
            DapBreakpointCondition = { text = "", texthl = "SignColumn", linehl = "", numhl = "" },
            DapBreakpointRejected = { text = "", texthl = "SignColumn", linehl = "", numhl = "" },
            DapLogPoint = { text = "", texthl = "SignColumn", linehl = "", numhl = "" },
            DapStopped = { text = "󱋞 ", texthl = "SignColumn", linehl = "debugPC", numhl = "" },
        }
        for name, opts in pairs(signs) do
            vim.fn.sign_define(name, opts)
        end

        local dap = require("dap")

        vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
        vim.keymap.set("n", "<f5>", dap.continue, { desc = "Start/continue" })
        vim.keymap.set("n", "<f9>", dap.step_over, { desc = "Step over" })
        vim.keymap.set("n", "<f10>", dap.step_into, { desc = "Step into" })
        vim.keymap.set("n", "<f11>", dap.step_out, { desc = "Step out" })
        vim.keymap.set("n", "<leader>dl", dap.run_last, { desc = "Run last" })
        vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "Inspect" })
        vim.keymap.set("n", "<leader>dk", dap.terminate, { desc = "Kill" })

        -- local dapui = require("dapui")
        -- dapui.setup()
        --
        -- dap.listeners.before.attach.dapui_config = function()
        --     dapui.open()
        -- end
        --
        -- dap.listeners.before.launch.dapui_config = function()
        --     dapui.open()
        -- end
        --
        -- dap.listeners.before.event_terminated.dapui_config = function()
        --     dapui.close()
        -- end
        --
        -- dap.listeners.before.event_exited.dapui_config = function()
        --     dapui.close()
        -- end
        --
        -- vim.keymap.set("n", "<leader>duu", dapui.open, { desc = "Open debugger UI" })
        -- vim.keymap.set("n", "<leader>duc", dapui.close, { desc = "Close debugger UI" })

        local dap_virtual_text = require("nvim-dap-virtual-text")
        dap_virtual_text.setup()

        -- Rust --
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
    end,
}
