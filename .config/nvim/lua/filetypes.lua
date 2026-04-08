vim.filetype.add({
    extension = {
        tf = "terraform",
    },
    filename = {
        Vagrantfile = "ruby",
    },
    pattern = {
        ["%.env"] = "dosini",
        ["%.env%..*"] = "dosini",
    },
})
