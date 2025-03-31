return {
    "nvim-neo-tree/neo-tree.nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        -- "3rd/image.nvim", -- Optional image support in preview window: See `# Preview Mode` for more information
    },
    opts = {
        default_component_configs = {
            icon = {
                folder_closed = FILE_SYMBOLS.folder,
                folder_open = FILE_SYMBOLS.folder_open,
                folder_empty = FILE_SYMBOLS.folder_empty,
            },
            modified = {
                symbol = FILE_SYMBOLS.modified,
            },
            git_status = {
                symbols = {
                    added = GIT_SYMBOLS.added,
                    modified = GIT_SYMBOLS.modified,
                    deleted = GIT_SYMBOLS.deleted,
                    renamed = GIT_SYMBOLS.renamed,
                    untracked = GIT_SYMBOLS.untracked,
                    ignored = GIT_SYMBOLS.ignored,
                    unstaged = GIT_SYMBOLS.unstaged,
                    staged = GIT_SYMBOLS.staged,
                    conflict = GIT_SYMBOLS.conflict,
                },
            },
        },
        filesystem = {
            filtered_items = {
                hide_dotfiles = false,
                hide_gitignored = false,
                hide_hidden = false,
            },
            follow_current_file = {
                enable = true,
            },
        },
    },
    keys = {
        { "<leader>tr", "<cmd>Neotree toggle reveal<cr>", mode = "n", desc = "Toggle file tree" },
    },
}
